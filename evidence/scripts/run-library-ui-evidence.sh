#!/bin/bash
# Run the real asset-library UI flow against the exact base and PR #1029 heads.
set -euo pipefail
WORK=/home/ubuntu/work/od-prs-1027-1029
VENV="$WORK/venv"
CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1248/chrome-headless-shell-linux64/chrome-headless-shell"
PW="$WORK/pw/node_modules/playwright-core/index.mjs"
OUT="$WORK/evidence-work/pr1029-ui"
ASSET="$WORK/evidence-work/assets/od-ui-asset.png"
mkdir -p "$OUT" "$WORK/tmp"

run_flow() {
  local label=$1 tree=$2 port=$3 webport=$4
  local root
  root=$(mktemp -d /tmp/opendirector-creation-tip-XXXXXX)
  local py="$VENV/bin/python"
  (
    cd "$tree"
    PYTHONPATH="$tree:$tree/packages/core/src:$tree/apps/api/src" \
      "$py" tests/browser/creation_server.py --port "$port" --root "$root" \
      > "$WORK/tmp/ui-$label-server.log" 2>&1
  ) &
  local server_pid=$!
  (
    cd "$tree"
    OPENDIRECTOR_API_URL="http://127.0.0.1:$port" \
      node node_modules/.bin/vite --host 127.0.0.1 --port "$webport" --strictPort \
      > "$WORK/tmp/ui-$label-vite.log" 2>&1
  ) &
  local vite_pid=$!
  cleanup_flow() {
    kill "$vite_pid" "$server_pid" 2>/dev/null || true
    wait "$vite_pid" 2>/dev/null || true
    wait "$server_pid" 2>/dev/null || true
  }
  local ok=0
  for _ in $(seq 1 150); do
    if curl -sf -H 'X-OpenDirector-Request: 1' "http://127.0.0.1:$port/api/creation-test-health" >/dev/null \
       && curl -sf "http://127.0.0.1:$webport/" >/dev/null; then
      ok=1; break
    fi
    sleep 0.2
  done
  if [ "$ok" != 1 ]; then
    echo "services failed for $label" >&2
    cat "$WORK/tmp/ui-$label-server.log" "$WORK/tmp/ui-$label-vite.log" >&2 || true
    cleanup_flow
    return 1
  fi
  cp "$ASSET" "$OUT/od-ui-asset.png"
  PLAYWRIGHT_MODULE="$PW" CHROMIUM_PATH="$CHROME" \
    CREATION_WEB_URL="http://127.0.0.1:$webport" OD_ROOT="$root" OD_OUT="$OUT" \
    OD_LABEL="$label" OD_PNG="$ASSET" \
    node "$WORK/evidence-work/scripts/ui-library-flow.mjs"
  cleanup_flow
  rm -rf "$root"
}

run_flow base "$WORK/repo" 18118 15188
run_flow tip "$WORK/replay/1029" 18119 15189

"$VENV/bin/python" - "$OUT" <<'PY'
import sys
from pathlib import Path
from PIL import Image
out = Path(sys.argv[1])
for name in ("1-healthy", "2-damaged", "3-after-reupload"):
    for label in ("base", "tip"):
        src = out / f"{label}-{name}.png"
        dst = out / f"{label}-{name}-crop.png"
        with Image.open(src) as im:
            assert im.size == (1500, 1000), (src, im.size)
            crop = im.crop((320, 60, 1195, 400))
            assert crop.size == (875, 340), (dst, crop.size)
            crop.save(dst)
print("crops verified 875x340")
PY
