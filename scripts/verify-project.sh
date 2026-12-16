#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for item in README.md docs/BUILD.md docs/EDITION-PROFILES.md config/editions/s30.json config/editions/p710.json; do
  [[ -s "$ROOT/$item" ]] || { echo "Missing or empty: $item" >&2; exit 1; }
done
if command -v python3 >/dev/null 2>&1; then
  python3 - "$ROOT" <<'PY'
import json, pathlib, sys
root = pathlib.Path(sys.argv[1])
for name in ("s30", "p710"):
    with (root / "config/editions" / f"{name}.json").open(encoding="utf-8") as f:
        data = json.load(f)
    assert data["edition"] == name.upper()
print("Edition JSON validation passed.")
PY
fi
echo "Gaming OS project validation passed."
