#!/usr/bin/env bash
set -euo pipefail

JOBS=3
while [[ $# -gt 0 ]]; do
  case "$1" in
    -j|--jobs) JOBS="$2"; shift 2 ;;
    *) echo "Usage: bash scripts/build-all.sh [-j JOBS]"; exit 1 ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

echo "=== 1. Building 546 baseline modules ==="
python3 scripts/build-quad.py baseline -j 1

echo "=== 2. Building core four-prime verification engine ==="
python3 scripts/build-quad.py core -j 1

for fam in 1 2 3 5 6 8; do
  echo "=========================================="
  echo "  FAMILY $fam: GENERATE & VERIFY (j=$JOBS)"
  echo "=========================================="
  (cd src && node ../scripts/generate-quad-geo.js "$fam")
  python3 scripts/build-quad.py geo "$fam" -j "$JOBS"
  (cd src && node ../scripts/generate-quad-prune-lite.js "$fam")
  python3 scripts/build-quad.py prune "$fam" -j "$JOBS"
done

echo "=========================================="
echo "  FINAL ASSEMBLY: A273568Complete.lean"
echo "=========================================="
python3 scripts/build-quad.py complete
