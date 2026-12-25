#!/usr/bin/env python3
"""Portable, memory-aware parallel Lean 4 module builder for A273568."""
import argparse, csv, json, os, shutil, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_DIR = os.path.join(REPO_ROOT, "src")
OUT_DIR = os.path.join(REPO_ROOT, ".lake", "build", "lib", "lean")
LOG_DIR = os.path.join(REPO_ROOT, "logs")
AUDIT_TSV = os.path.join(REPO_ROOT, "audit", "modules.tsv")

def get_lean_path():
    os.makedirs(OUT_DIR, exist_ok=True)
    lp = subprocess.check_output(
        ["lake", "env", "printenv", "LEAN_PATH"],
        cwd=REPO_ROOT, text=True
    ).strip()
    return f"{OUT_DIR}:{lp}"

def avail_mem_mb():
    try:
        with open("/proc/meminfo") as f:
            for line in f:
                if line.startswith("MemAvailable:"):
                    return int(line.split()[1]) // 1024
    except OSError:
        pass
    return 8192  # Non-Linux fallback

def compile_one(mod, lean_path, force=False):
    src = os.path.join(SRC_DIR, f"{mod}.lean")
    out = os.path.join(OUT_DIR, f"{mod}.olean")
    if not force and os.path.exists(out) and os.path.getmtime(out) >= os.path.getmtime(src):
        return {"mod": mod, "skipped": True, "sec": 0.0, "rss_mb": 0.0, "rc": 0}
    env = os.environ.copy()
    env["LEAN_PATH"] = lean_path
    lean_cmd = ["lean", "-D", "Elab.async=false", "-o", out, src]
    has_gnu_time = os.path.exists("/usr/bin/time")
    cmd = (["/usr/bin/time", "-f", "MAXRSS_KB=%M"] + lean_cmd) if has_gnu_time else lean_cmd
    t0 = time.time()
    proc = subprocess.run(cmd, cwd=REPO_ROOT, env=env, capture_output=True, text=True)
    dt = round(time.time() - t0, 2)
    rss_kb = 0
    err_lines = []
    for line in (proc.stderr or "").splitlines():
        if line.startswith("MAXRSS_KB="):
            try:
                rss_kb = int(line.split("=")[1])
            except ValueError:
                pass
        else:
            err_lines.append(line)
    if proc.returncode != 0 and os.path.exists(out):
        try:
            os.remove(out)
        except OSError:
            pass
    return {
        "mod": mod, "skipped": False, "sec": dt,
        "rss_mb": round(rss_kb / 1024, 1), "rc": proc.returncode,
        "stdout": (proc.stdout or "").strip(),
        "stderr": "\n".join(err_lines).strip(),
    }

def run_stage(name, mods, lean_path, jobs=3, force=False, mem_guard_mb=5500, log_fp=None):
    print(f"=== Stage: {name} ({len(mods)} modules, j={jobs}) ===", flush=True)
    t0 = time.time()
    if jobs <= 1 or len(mods) <= 1:
        for m in mods:
            r = compile_one(m, lean_path, force=force)
            tag = "SKIP" if r["skipped"] else ("OK" if r["rc"] == 0 else f"FAIL({r['rc']})")
            print(f"  [{tag}] {m}: {r['sec']}s, {r['rss_mb']} MiB", flush=True)
            if log_fp:
                log_fp.write(json.dumps(r) + "\n"); log_fp.flush()
            if r["rc"] != 0:
                if r["stdout"]: print(r["stdout"])
                if r["stderr"]: print(r["stderr"], flush=True)
                sys.exit(1)
    else:
        with ThreadPoolExecutor(max_workers=jobs) as ex:
            futs, idx, done = {}, 0, 0
            while idx < len(mods) or futs:
                while idx < len(mods) and len(futs) < jobs:
                    if futs and avail_mem_mb() < mem_guard_mb:
                        time.sleep(1.0)
                        break
                    m = mods[idx]; idx += 1
                    futs[ex.submit(compile_one, m, lean_path, force)] = m
                if not futs:
                    time.sleep(0.3); continue
                finished = [f for f in list(futs) if f.done()]
                if not finished:
                    time.sleep(0.3); continue
                for f in finished:
                    m = futs.pop(f)
                    r = f.result()
                    done += 1
                    tag = "SKIP" if r["skipped"] else ("OK" if r["rc"] == 0 else f"FAIL({r['rc']})")
                    print(f"  [{done}/{len(mods)} {tag}] {m}: {r['sec']}s, {r['rss_mb']} MiB", flush=True)
                    if log_fp:
                        log_fp.write(json.dumps(r) + "\n"); log_fp.flush()
                    if r["rc"] != 0:
                        if r["stdout"]: print(r["stdout"])
                        if r["stderr"]: print(r["stderr"], flush=True)
                        sys.exit(1)
    print(f"=== Stage {name} DONE in {round(time.time() - t0, 2)}s ===", flush=True)

def load_manifest(kind, fam):
    for base in [SRC_DIR, os.path.join(REPO_ROOT, "manifests")]:
        p = os.path.join(base, f"quad-{kind}-manifest-{fam}.json")
        if os.path.exists(p):
            return json.load(open(p))
    raise FileNotFoundError(f"Manifest quad-{kind}-manifest-{fam}.json not found; run generate-quad-{kind}.js first.")

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["baseline", "core", "geo", "prune", "complete"])
    ap.add_argument("fam", type=int, nargs="?", default=0)
    ap.add_argument("-j", "--jobs", type=int, default=3)
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--mem-guard", type=int, default=5500)
    args = ap.parse_args()

    os.makedirs(LOG_DIR, exist_ok=True)
    lean_path = get_lean_path()

    if args.mode == "baseline":
        mods = []
        with open(AUDIT_TSV, newline="") as f:
            for row in csv.DictReader(f, delimiter="\t"):
                if row["module"].strip():
                    mods.append(row["module"].strip())
        # Compile baseline modules sequentially to respect topological order safely
        with open(os.path.join(LOG_DIR, "build-baseline.jsonl"), "a") as fp:
            run_stage("baseline-546", mods, lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
    elif args.mode == "core":
        core_mods = ["A273568BTree", "A273568QuadFastGeo", "A273568QuadPruneLiteDefs", "A273568QuadPruneLiteProof"]
        with open(os.path.join(LOG_DIR, "build-core.jsonl"), "a") as fp:
            run_stage("quad-core-engine", core_mods, lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
    elif args.mode == "geo":
        man = load_manifest("geo", args.fam)
        with open(os.path.join(LOG_DIR, f"build-geo-{args.fam}.jsonl"), "a") as fp:
            run_stage(f"geo-{args.fam}-table", [man["tableMod"]], lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"geo-{args.fam}-pool-chunks", man["poolChunks"], lean_path, jobs=args.jobs, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"geo-{args.fam}-pool+tabs", [man["poolMod"]] + man["repTabs"], lean_path, jobs=args.jobs, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"geo-{args.fam}-faces", man["faceMods"], lean_path, jobs=args.jobs, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"geo-{args.fam}-family", [man["familyMod"]], lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
    elif args.mode == "prune":
        man = load_manifest("prune", args.fam)
        cut_mods = [c.replace(".lean", "") for c in man["cutModules"]]
        cut_set = set(cut_mods)
        cut_wrappers = [m for m in cut_mods if (m + "a") in cut_set]
        cut_leaves = [m for m in cut_mods if (m + "a") not in cut_set]
        with open(os.path.join(LOG_DIR, f"build-prune-{args.fam}.jsonl"), "a") as fp:
            run_stage(f"prune-{args.fam}-base", [
                man["movesFile"].replace(".lean", ""),
                man["layersFile"].replace(".lean", "")
            ], lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"prune-{args.fam}-cuts-leaves", cut_leaves, lean_path, jobs=args.jobs, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            if cut_wrappers:
                run_stage(f"prune-{args.fam}-cuts-wrappers", cut_wrappers, lean_path, jobs=args.jobs, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
            run_stage(f"prune-{args.fam}-final", [man["finalFile"].replace(".lean", "")], lean_path, jobs=1, force=args.force, mem_guard_mb=args.mem_guard, log_fp=fp)
    elif args.mode == "complete":
        r = compile_one("A273568Complete", lean_path, force=True)
        log_path = os.path.join(LOG_DIR, "A273568Complete.log")
        with open(log_path, "w") as f:
            if r["stdout"]: f.write(r["stdout"] + "\n")
            if r["stderr"]: f.write(r["stderr"] + "\n")
            f.write(f"COMPLETE ELAPSED={r['sec']} MAXRSS_MIB={r['rss_mb']}\n")
        print(r["stdout"])
        if r["stderr"]: print(r["stderr"])
        print(f"COMPLETE ELAPSED={r['sec']}s MAXRSS={r['rss_mb']} MiB (rc={r['rc']})")
        sys.exit(r["rc"])

if __name__ == "__main__":
    main()
