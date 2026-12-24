#!/usr/bin/env bash
set -euo pipefail
cd /home/qsmx/文档/leanofyan/a273568-research-25uuky3a/A273568/project

for fam in 1 2 3 5 6; do
  echo "=========================================="
  echo "  FAMILY $fam: GEOMETRY (j=3)"
  echo "=========================================="
  python3 build-quad.py geo "$fam" -j 3
  echo "=========================================="
  echo "  FAMILY $fam: PRUNING (j=3)"
  echo "=========================================="
  python3 build-quad.py prune "$fam" -j 3
done

echo "=========================================="
echo "  FINAL ASSEMBLY: A273568Complete.lean"
echo "=========================================="
LAKE_DIR=/tmp/a273568-lake.3bdKcG
LEAN_BIN=/tmp/a273568-lean.uH0aNs/lean-4.33.1-linux/bin
DATA_DIR=/tmp/a273568-data.h67LRb
export PATH="$LEAN_BIN:$PATH"
LP="$(cd "$LAKE_DIR" && lake env printenv LEAN_PATH)"
F8_DIRS="$(find /tmp/a273568-family8-h6004qrj /tmp/a273568-four-faces-4btygn4g /tmp/a273568-negx-qykqwd1w /tmp/a273568-rep1-5oejrxnd -type d | paste -sd: -)"
export LEAN_PATH="$DATA_DIR:$F8_DIRS:$LP"
/usr/bin/time -f "COMPLETE ELAPSED=%e MAXRSS_KB=%M" "$LEAN_BIN/lean" -D Elab.async=false -o "$DATA_DIR/A273568Complete.olean" A273568Complete.lean 2>&1 | tee A273568Complete.log
