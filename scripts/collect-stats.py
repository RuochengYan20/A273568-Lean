#!/usr/bin/env python3
"""Collect verified timing, peak RSS, and module statistics from logs/build-*.jsonl."""
import json, os

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOG_DIR = os.path.join(REPO_ROOT, "logs")
MAN_DIR = os.path.join(REPO_ROOT, "manifests")

def summarize_jsonl(path, manifest_mods=None):
    if not os.path.exists(path):
        return None
    by_mod = {}
    with open(path) as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            rec = json.loads(line)
            m = rec["mod"]
            if rec.get("rc", 0) != 0:
                continue
            if not rec.get("skipped", False) or m not in by_mod:
                by_mod[m] = rec
    mods = [m for m in manifest_mods if m in by_mod] if manifest_mods else list(by_mod.keys())
    recs = [by_mod[m] for m in mods]
    return {
        "modules_logged": len(recs),
        "modules_expected": len(manifest_mods) if manifest_mods else len(recs),
        "non_skipped": sum(1 for r in recs if not r.get("skipped", False)),
        "cpu_sum_sec": round(sum(r["sec"] for r in recs), 2),
        "max_rss_mb": round(max((r["rss_mb"] for r in recs), default=0.0), 1),
    }

def main():
    out = {}
    for fam in [1, 2, 3, 5, 6, 8]:
        out[fam] = {}
        gm = os.path.join(MAN_DIR, f"quad-geo-manifest-{fam}.json")
        if os.path.exists(gm):
            man = json.load(open(gm))
            mods = [man["tableMod"]] + man["poolChunks"] + [man["poolMod"]] + man["repTabs"] + man["faceMods"] + [man["familyMod"]]
            out[fam]["geo"] = summarize_jsonl(os.path.join(LOG_DIR, f"build-geo-{fam}.jsonl"), mods)
        pm = os.path.join(MAN_DIR, f"quad-prune-manifest-{fam}.json")
        if os.path.exists(pm):
            man = json.load(open(pm))
            mods = [man["movesFile"].replace(".lean",""), man["layersFile"].replace(".lean","")] + \
                   [c.replace(".lean","") for c in man["cutModules"]] + \
                   [man["finalFile"].replace(".lean","")]
            out[fam]["prune"] = summarize_jsonl(os.path.join(LOG_DIR, f"build-prune-{fam}.jsonl"), mods)
    print(json.dumps(out, indent=2))

if __name__ == "__main__":
    main()
