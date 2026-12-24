#!/usr/bin/env python3
"""Parallel, memory-aware Lean 4 module builder with per-module timing & peak RSS logging."""
import argparse, json, os, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor, as_completed

PROJ_DIR = "/home/qsmx/文档/leanofyan/a273568-research-25uuky3a/A273568/project"
DATA_DIR = "/tmp/a273568-data.h67LRb"
LAKE_DIR = "/tmp/a273568-lake.3bdKcG"
LEAN_BIN = "/tmp/a273568-lean.uH0aNs/lean-4.33.1-linux/bin"

def get_lean_path():
    env = os.environ.copy()
    env["PATH"] = f"{LEAN_BIN}:{env.get('PATH', '')}"
    lp = subprocess.check_output(
        ["lake", "env", "printenv", "LEAN_PATH"],
        cwd=LAKE_DIR, env=env, text=True
    ).strip()
    extra = []
    for root in ["/tmp/a273568-family8-h6004qrj", "/tmp/a273568-four-faces-4btygn4g",
                 "/tmp/a273568-negx-qykqwd1w", "/tmp/a273568-rep1-5oejrxnd"]:
        if os.path.isdir(root):
            for dp, _, _ in os.walk(root):
                extra.append(dp)
    return ":".join([DATA_DIR] + extra + [lp])

def avail_mem_mb():
    with open("/proc/meminfo") as f:
        for line in f:
            if line.startswith("MemAvailable:"):
                return int(line.split()[1]) // 1024
    return 4096

def compile_one(mod, lean_path, force=False, mem_limit_mb=None):
    src = os.path.join(PROJ_DIR, f"{mod}.lean")
    out = os.path.join(DATA_DIR, f"{mod}.olean")
    if not force and os.path.exists(out) and os.path.getmtime(out) >= os.path.getmtime(src):
        return {"mod": mod, "skipped": True, "sec": 0.0, "rss_mb": 0, "rc": 0}
    env = os.environ.copy()
    env["PATH"] = f"{LEAN_BIN}:{env.get('PATH', '')}"
    env["LEAN_PATH"] = lean_path
    cmd = ["/usr/bin/time", "-f", "MAXRSS_KB=%M",
           os.path.join(LEAN_BIN, "lean"), "-D", "Elab.async=false"]
    if mem_limit_mb:
        cmd += ["-M", str(mem_limit_mb)]
    cmd += ["-o", out, src]
    t0 = time.time()
    proc = subprocess.run(cmd, env=env, capture_output=True, text=True)
    dt = round(time.time() - t0, 2)
    rss_kb = 0
    err_lines = []
    for line in (proc.stderr or "").splitlines():
        if line.startswith("MAXRSS_KB="):
            try: rss_kb = int(line.split("=")[1])
            except ValueError: pass
        else:
            err_lines.append(line)
    if proc.returncode != 0 and os.path.exists(out):
        try: os.remove(out)
        except OSError: pass
    return {
        "mod": mod, "skipped": False, "sec": dt,
        "rss_mb": round(rss_kb / 1024, 1), "rc": proc.returncode,
        "stdout": (proc.stdout or "").strip(),
        "stderr": "\n".join(err_lines).strip()
    }

def run_stage(name, mods, lean_path, jobs=3, force=False, log_fp=None):
    print(f"=== Stage: {name} ({len(mods)} modules, j={jobs}) ===", flush=True)
    t0 = time.time()
    results = []
    if jobs <= 1 or len(mods) <= 1:
        for m in mods:
            r = compile_one(m, lean_path, force=force)
            results.append(r)
            tag = "SKIP" if r["skipped"] else ("OK" if r["rc"] == 0 else f"FAIL({r['rc']})")
            print(f"  [{tag}] {m}: {r['sec']}s, {r['rss_mb']} MiB", flush=True)
            if log_fp:
                log_fp.write(json.dumps(r) + "\n"); log_fp.flush()
            if r["rc"] != 0:
                print(r["stdout"]); print(r["stderr"], flush=True)
                sys.exit(1)
    else:
        with ThreadPoolExecutor(max_workers=jobs) as ex:
            futs = {}
            idx = 0
            done = 0
            while idx < len(mods) or futs:
                while idx < len(mods) and len(futs) < jobs:
                    if len(futs) > 0 and avail_mem_mb() < 5500:
                        time.sleep(1.0)
                        break
                    m = mods[idx]; idx += 1
                    futs[ex.submit(compile_one, m, lean_path, force)] = m
                if not futs:
                    time.sleep(0.5); continue
                finished = [f for f in list(futs) if f.done()]
                if not finished:
                    time.sleep(0.3); continue
                for f in finished:
                    m = futs.pop(f)
                    r = f.result()
                    results.append(r)
                    done += 1
                    tag = "SKIP" if r["skipped"] else ("OK" if r["rc"] == 0 else f"FAIL({r['rc']})")
                    print(f"  [{done}/{len(mods)} {tag}] {m}: {r['sec']}s, {r['rss_mb']} MiB", flush=True)
                    if log_fp:
                        log_fp.write(json.dumps(r) + "\n"); log_fp.flush()
                    if r["rc"] != 0:
                        print(r["stdout"]); print(r["stderr"], flush=True)
                        sys.exit(1)
    dt = round(time.time() - t0, 2)
    print(f"=== Stage {name} DONE in {dt}s ===", flush=True)
    return results

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["prune", "geo"])
    ap.add_argument("fam", type=int)
    ap.add_argument("-j", "--jobs", type=int, default=3)
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--limit-faces", type=int, default=0)
    args = ap.parse_args()

    lean_path = get_lean_path()
    log_path = os.path.join(PROJ_DIR, f"build-{args.mode}-{args.fam}.jsonl")
    with open(log_path, "a") as log_fp:
        if args.mode == "prune":
            man = json.load(open(os.path.join(PROJ_DIR, f"quad-prune-manifest-{args.fam}.json")))
            run_stage(f"prune-{args.fam}-base", [
                man["movesFile"].replace(".lean", ""),
                man["layersFile"].replace(".lean", "")
            ], lean_path, jobs=1, force=args.force, log_fp=log_fp)
            cut_mods = [c.replace(".lean", "") for c in man["cutModules"]]
            cut_set = set(cut_mods)
            cut_wrappers = [m for m in cut_mods if (m + "a") in cut_set]
            cut_leaves = [m for m in cut_mods if (m + "a") not in cut_set]
            run_stage(f"prune-{args.fam}-cuts-leaves", cut_leaves, lean_path, jobs=args.jobs, force=args.force, log_fp=log_fp)
            if cut_wrappers:
                run_stage(f"prune-{args.fam}-cuts-wrappers", cut_wrappers, lean_path, jobs=args.jobs, force=args.force, log_fp=log_fp)
            run_stage(f"prune-{args.fam}-final", [
                man["finalFile"].replace(".lean", "")
            ], lean_path, jobs=1, force=args.force, log_fp=log_fp)
        elif args.mode == "geo":
            man = json.load(open(os.path.join(PROJ_DIR, f"quad-geo-manifest-{args.fam}.json")))
            run_stage(f"geo-{args.fam}-table", [man["tableMod"]], lean_path, jobs=1, force=args.force, log_fp=log_fp)
            run_stage(f"geo-{args.fam}-pool-chunks", man["poolChunks"], lean_path, jobs=args.jobs, force=args.force, log_fp=log_fp)
            run_stage(f"geo-{args.fam}-pool+tabs", [man["poolMod"]] + man["repTabs"], lean_path, jobs=args.jobs, force=args.force, log_fp=log_fp)
            faces = man["faceMods"][:args.limit_faces] if args.limit_faces > 0 else man["faceMods"]
            run_stage(f"geo-{args.fam}-faces", faces, lean_path, jobs=args.jobs, force=args.force, log_fp=log_fp)
            if args.limit_faces == 0:
                run_stage(f"geo-{args.fam}-family", [man["familyMod"]], lean_path, jobs=1, force=args.force, log_fp=log_fp)

if __name__ == "__main__":
    main()
