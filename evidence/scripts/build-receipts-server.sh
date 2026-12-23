#!/bin/bash
set -u
WORK=/home/ubuntu/work/od-prs-1027-1029
EVID=$WORK/evidence-work
VENV=$WORK/venv
OUT=$EVID/receipts
PYBIN=$VENV/bin/python
CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1248/chrome-headless-shell-linux64/chrome-headless-shell"
FFMPEG=$(command -v ffmpeg)
FFPROBE=$(command -v ffprobe)
export PATH="$HOME/.nvm/versions/node/v22.23.2/bin:$PATH"
mkdir -p "$OUT" "$WORK/tmp"

header() {
  local f=$1 label=$2 wt=$3 head=$4 base=$5
  {
    echo "# receipt: $label"
    echo "worktree: $wt"
    echo "head: $head"
    echo "head tree: $(git -C $wt rev-parse HEAD^{tree})"
    echo "base (upstream/main): $base"
    echo "base tree: 8a6aceae1ffe198ad40f12ad586840cb07978b85"
    echo "date: $(date -u +%FT%TZ)"
    echo "python: $($PYBIN -V 2>&1)"
    echo "pytest: $($PYBIN -m pytest --version 2>&1 | head -1)"
    echo "node: $(node --version)"
    echo "uname: $(uname -srm)"
    echo "chrome: $CHROME"
    echo "ffmpeg: $FFMPEG ($($FFMPEG -version 2>&1 | head -1))"
    echo "ffprobe: $FFPROBE ($($FFPROBE -version 2>&1 | head -1))"
  } > "$f"
}

shared_checks() {
  local f=$1 name=$2 wt=$3
  cd "$wt" || return 1
  export PYTHONPATH="$wt:$wt/packages/core/src:$wt/apps/api/src"
  {
    echo
    echo "== lint-imports (CI core shard) =="
    $VENV/bin/lint-imports 2>&1
    echo
    echo "== python scripts/generate_contracts.py --check (CI core shard) =="
    $PYBIN scripts/generate_contracts.py --check 2>&1
    echo
    echo "== layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards =="
    $PYBIN -m pytest tests --collect-only -q -m cpu --ci-profile="$WORK/tmp/$name-inventory.json" 2>&1 | tail -25
    $PYBIN scripts/ci/check_test_layers.py --profile "$WORK/tmp/$name-inventory.json" --check-shards 2>&1
    echo
    echo "== core shard: pytest -n 4 --dist worksteal -q -ra -m cpu --durations=50 (CI file list) =="
    files=()
    while IFS= read -r line; do
      [ -n "$line" ] && files+=("$line")
    done < <($PYBIN scripts/ci/check_test_layers.py --list-shard core)
    echo "shard files: ${#files[@]}"
    $PYBIN -m pytest "${files[@]}" -n 4 --dist worksteal --basetemp="$WORK/tmp/$name-pt" \
      -q -ra -m cpu --durations=50 \
      --junitxml="$WORK/tmp/$name-core-junit.xml" --ci-profile="$WORK/tmp/$name-core.json" 2>&1
    echo
    echo "== check_test_layers --verify-shard core =="
    $PYBIN scripts/ci/check_test_layers.py --profile "$WORK/tmp/$name-core.json" --verify-shard core 2>&1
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

run_pr() {
  local n=$1 name=$2 target=$3 walk=$4 before_files=$5 head=$6
  local wt="$WORK/replay/$n"
  local base=fe35a312d64417b3de53210f93e92073dce9978c
  local f="$OUT/$name.txt"
  local rootc
  rootc=$(git -C "$wt" rev-list --max-parents=0 HEAD)
  header "$f" "$name" "$wt" "$head" "$base"
  cd "$wt" || return 1
  export PYTHONPATH="$wt:$wt/packages/core/src:$wt/apps/api/src"
  export OPENDIRECTOR_CHROME_BIN="$CHROME"
  export OPENDIRECTOR_FFMPEG_BIN="$FFMPEG"
  {
    echo
    echo "== targeted: $target =="
    $PYBIN -m pytest $target -v --tb=short 2>&1
    if [ "$n" = "1027" ]; then
      echo
      echo "== CI-safe budget regression: tests/python/motion/test_motion_inspect_v2.py::test_chrome_inspect_visible_clip_under_hidden_ancestor =="
      $PYBIN -m pytest tests/python/motion/test_motion_inspect_v2.py::test_chrome_inspect_visible_clip_under_hidden_ancestor -v --tb=short 2>&1
    fi
    echo
    echo "== real walkthrough on this head =="
    EXPORT_VIDEO_PATH="$OUT/pr1028-export.mp4" \
      $PYBIN "$walk" 2>&1
  } >> "$f"
  local bf="$OUT/$name-before.txt"
  {
    echo "# $name: the same walkthrough against the base versions of the touched files"
    echo "base (upstream/main): $base"
    echo "files: $before_files"
    echo "date: $(date -u +%FT%TZ)"
  } > "$bf"
  git -C "$wt" checkout -q "$rootc" -- $before_files
  cd "$wt" || return 1
  EXPORT_VIDEO_PATH="$OUT/pr1028-export-before.mp4" $PYBIN "$walk" >> "$bf" 2>&1
  git -C "$wt" checkout -q HEAD -- $before_files
  shared_checks "$f" "$name" "$wt"
  echo "done: $name -> $f ($(wc -l < "$f") lines)"
}

case "${1:-all}" in
  1027) run_pr 1027 pr1027-fix-motion-inspect-slot-budget "tests/python/motion/test_motion_inspect_slot_budget.py" "$EVID/scripts/walkthrough-inspect.py" "packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py apps/api/src/opendirector_api/localization.py" d19fb1c8de98d90d3504068eb49c2c5f27f432c3 ;;
  1028) run_pr 1028 pr1028-fix-motion-render-job-terminal-state "tests/python/motion/test_motion_render_job_state.py" "$EVID/scripts/walkthrough-render.py" "packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py" 6fbff2608d11076dfd415a943882947f93ed9fbd ;;
  1029) run_pr 1029 pr1029-fix-library-blob-integrity "tests/python/assets/test_library_blob_integrity.py" "$EVID/scripts/walkthrough-library.py" "packages/core/src/opendirector/infrastructure/library_store.py apps/api/src/opendirector_api/localization.py" e89a0737b4949f4e845c025576836fff256ef537 ;;
  *) echo "usage: $0 1027|1028|1029"; exit 1 ;;
esac
