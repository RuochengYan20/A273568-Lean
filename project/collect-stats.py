#!/usr/bin/env python3
"""Collect verified timing, peak RSS, and module statistics from build-*.jsonl logs."""
import glob, json, os, sys

PROJ = "/home/qsmx/文档/leanofyan/a273568-research-25uuky3a/A273568/project"
DATA = "/tmp/a273568-data.h67LRb"

def summarize_jsonl(path, manifest_mods=None):
    """Deduplicate by module name, keeping the last non-skipped (or last) entry."""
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
    if manifest_mods is not None:
        mods = [m for m in manifest_mods if m in by_mod]
    else:
        mods = list(by_mod.keys())
    recs = [by_mod[m] for m in mods]
    total_cpu_s = sum(r["sec"] for r in recs)
    max_rss = max((r["rss_mb"] for r in recs), default=0.0)
    non_skip = sum(1 for r in recs if not r.get("skipped", False))
    olean_count = sum(1 for m in (manifest_mods or mods) if os.path.exists(os.path.join(DATA, f"{m}.olean")))
    return {
        "modules_logged": len(recs),
        "modules_expected": len(manifest_mods) if manifest_mods is not None else len(recs),
        "oleans_present": olean_count,
        "non_skipped": non_skip,
        "cpu_sum_sec": round(total_cpu_s, 2),
        "max_rss_mb": round(max_rss, 1),
        "top5_slowest": sorted([(r["mod"], r["sec"], r["rss_mb"]) for r in recs], key=lambda x: -x[1])[:5],
    }

def main():
    out = {}
    for fam in [1, 2, 3, 5, 6, 8]:
        out[fam] = {}
        geo_man_p = os.path.join(PROJ, f"quad-geo-manifest-{fam}.json")
        if os.path.exists(geo_man_p):
            man = json.load(open(geo_man_p))
            geo_mods = [man["tableMod"]] + man["poolChunks"] + [man["poolMod"]] + man["repTabs"] + man["faceMods"] + [man["familyMod"]]
            out[fam]["geo"] = summarize_jsonl(os.path.join(PROJ, f"build-geo-{fam}.jsonl"), geo_mods)
        prune_man_p = os.path.join(PROJ, f"quad-prune-manifest-{fam}.json")
        if os.path.exists(prune_man_p):
            man = json.load(open(prune_man_p))
            prune_mods = [man["movesFile"].replace(".lean",""), man["layersFile"].replace(".lean","")] + \
                         [c.replace(".lean","") for c in man["cutModules"]] + \
                         [man["finalFile"].replace(".lean","")]
            out[fam]["prune"] = summarize_jsonl(os.path.join(PROJ, f"build-prune-{fam}.jsonl"), prune_mods)
    print(json.dumps(out, indent=2))

if __name__ == "__main__":
    main()
