#!/usr/bin/env bash
set -euo pipefail
LAKE_DIR=/tmp/a273568-lake.3bdKcG
LEAN_BIN=/tmp/a273568-lean.uH0aNs/lean-4.33.1-linux/bin
DATA_DIR=/tmp/a273568-data.h67LRb
PROJ_DIR=/home/qsmx/文档/leanofyan/a273568-research-25uuky3a/A273568/project
export PATH="$LEAN_BIN:$PATH"
if [[ -z "${CACHED_LEAN_PATH:-}" ]]; then
  LP="$(cd "$LAKE_DIR" && lake env printenv LEAN_PATH)"
  export CACHED_LEAN_PATH="$DATA_DIR:$LP"
fi
export LEAN_PATH="$CACHED_LEAN_PATH"
mod="$1"
shift || true
exec "$LEAN_BIN/lean" -D Elab.async=false "$@" -o "$DATA_DIR/${mod}.olean" "$PROJ_DIR/${mod}.lean"
