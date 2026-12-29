#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${1:-$ROOT_DIR/dist}"

mkdir -p "$OUT_DIR"

if command -v uv >/dev/null 2>&1; then
    uv build --wheel --out-dir "$OUT_DIR" "$ROOT_DIR"
elif python3 -c "import build" >/dev/null 2>&1; then
    python3 -m build --wheel --outdir "$OUT_DIR" "$ROOT_DIR"
else
    python3 -m pip wheel --no-deps --wheel-dir "$OUT_DIR" "$ROOT_DIR"
fi

echo "Built wheel(s) in: $OUT_DIR"
ls -la "$OUT_DIR"/*.whl
