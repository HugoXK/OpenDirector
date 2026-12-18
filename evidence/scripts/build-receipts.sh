#!/bin/bash
# Builds verifiable receipts on the exact PR heads, mirroring the CI lanes that
# apply to these diffs (static gate, core python shard, layer audit, i18n checks).
set -u
ROOT=/private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode
VENV=$ROOT/.venv-od
OUT=$ROOT/receipts
PY=$VENV/bin/pytest
PYBIN=$VENV/bin/python
export PYTHONPATH=.:packages/core/src:apps/api/src
export PATH="$ROOT/od-bin:$HOME/.nvm/versions/node/v22.23.2/bin:$PATH"
FFMPEG=$($PYBIN -c "import imageio_ffmpeg; print(imageio_ffmpeg.get_ffmpeg_exe())")
mkdir -p "$OUT"

header() {
  local f=$1 label=$2 wt=$3 base=$4
  {
    echo "# receipt: $label"
    echo "worktree: $wt"
    echo "head: $(git -C "$wt" rev-parse HEAD)"
    echo "base (merge-base with upstream/main): $base"
    echo "date: $(date -u +%FT%TZ)"
    echo "python: $($PYBIN -V 2>&1)"
    echo "pytest: $($PY --version 2>&1 | head -1)"
    echo "node: $(node --version)"
    echo "uname: $(uname -srm)"
    echo "chrome: /Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    echo "ffmpeg: $FFMPEG ($(ffmpeg -version 2>&1 | head -1))"
    echo "ffprobe: $(command -v ffprobe) ($(ffprobe -version 2>&1 | head -1))"
  } > "$f"
}

shared_checks() {
  local f=$1 name=$2
  {
    echo
    echo "== lint-imports (CI core shard) =="
    $VENV/bin/lint-imports 2>&1
    echo
    echo "== python scripts/generate_contracts.py --check (CI core shard) =="
    $PYBIN scripts/generate_contracts.py --check 2>&1
    echo
    echo "== layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards =="
    $PY tests --collect-only -q -m cpu --ci-profile="$OUT/$name-inventory.json" 2>&1 | tail -25
    $PYBIN scripts/ci/check_test_layers.py --profile "$OUT/$name-inventory.json" --check-shards 2>&1
    echo
    echo "== core shard: pytest -q -ra -m cpu --durations=50 (CI file list) =="
    files=()
    while IFS= read -r line; do
      [ -n "$line" ] && files+=("$line")
    done < <($PYBIN scripts/ci/check_test_layers.py --list-shard core)
    echo "shard files: ${#files[@]}"
    $PY "${files[@]}" -q -ra -m cpu --durations=50 \
      --junitxml="$OUT/$name-core-junit.xml" --ci-profile="$OUT/$name-core.json" 2>&1
    echo
    echo "== check_test_layers --verify-shard core =="
    $PYBIN scripts/ci/check_test_layers.py --profile "$OUT/$name-core.json" --verify-shard core 2>&1
    echo
    echo "== node scripts/check-i18n.mjs (frontend lane) =="
    node scripts/check-i18n.mjs 2>&1
    echo
    echo "== node scripts/check-browser-locale.mjs (frontend lane) =="
    node scripts/check-browser-locale.mjs 2>&1
    echo
    echo "== node scripts/check-browser-manifest.mjs (frontend lane) =="
    node scripts/check-browser-manifest.mjs 2>&1
  } >> "$f"
}

run_branch() {
  local wt=$1 name=$2 target=$3 walk=$4 before_files=$5
  local f="$OUT/$name.txt"
  local base
  base=$(git -C "$wt" merge-base upstream/main HEAD)
  header "$f" "$name" "$wt" "$base"
  cd "$wt" || return 1
  {
    echo
    echo "== targeted: $target =="
    $PY "$target" -v --tb=short 2>&1
    echo
    echo "== real walkthrough on this head =="
    OPENDIRECTOR_FFMPEG_BIN="$FFMPEG" $PYBIN "$walk" 2>&1
  } >> "$f"
  if [ -n "$before_files" ]; then
    local bf="$OUT/$name-before.txt"
    {
      echo "# $name: the same walkthrough against the base versions of the touched files"
      echo "base: $base"
      echo "files: $before_files"
    } > "$bf"
    git checkout -q "$base" -- $before_files
    OPENDIRECTOR_FFMPEG_BIN="$FFMPEG" $PYBIN "$walk" >> "$bf" 2>&1
    git checkout -q HEAD -- $before_files
  fi
  shared_checks "$f" "$name"
  cd "$ROOT" || return 1
  echo "done: $name"
}

run_base() {
  local wt=$1 name=$2
  local f="$OUT/$name.txt"
  local base
  base=$(git -C "$wt" rev-parse HEAD)
  header "$f" "$name" "$wt" "$base"
  cd "$wt" || return 1
  shared_checks "$f" "$name"
  cd "$ROOT" || return 1
  echo "done: $name"
}

run_branch "$ROOT/od-wt-1027" pr1027-fix-motion-inspect-slot-budget \
  tests/python/motion/test_motion_inspect_slot_budget.py \
  "$OUT/walkthrough-inspect.py" \
  "packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py apps/api/src/opendirector_api/localization.py"

run_branch "$ROOT/od-wt-1028" pr1028-fix-motion-render-job-terminal-state \
  tests/python/motion/test_motion_render_job_state.py \
  "$OUT/walkthrough-render.py" \
  "packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py"

run_branch "$ROOT/od-wt-1029" pr1029-fix-library-blob-integrity \
  tests/python/assets/test_library_blob_integrity.py \
  "$OUT/walkthrough-library.py" \
  "packages/core/src/opendirector/infrastructure/library_store.py apps/api/src/opendirector_api/localization.py"

run_base "$ROOT/od-wt-base" base-5e5c5d2c

echo "all receipts written"
ls -la "$OUT"
