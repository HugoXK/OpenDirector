#!/bin/bash
# Captures the two core-shard deltas between the base receipt and the PR-head receipts.
set -u
ROOT=/private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode
VENV=$ROOT/.venv-od
OUT=$ROOT/receipts/notes-core-shard-delta.txt
PY=$VENV/bin/pytest
PYBIN=$VENV/bin/python
export PYTHONPATH=.:packages/core/src:apps/api/src
export PATH="$ROOT/od-bin:$HOME/.nvm/versions/node/v22.23.2/bin:$PATH"
T1="tests/python/desktop/test_installation.py::test_packaged_web_and_motion_render_routes_serve_upstream_threejs_license"
T2="tests/python/providers/test_generation_errors.py::test_local_processing_failure_is_distinct_from_provider_failure"

{
  echo "# receipt: core-shard delta between the base run and the PR-head runs"
  echo "worktrees: od-wt-base ($(git -C "$ROOT/od-wt-base" rev-parse HEAD))"
  echo "           od-wt-1027 ($(git -C "$ROOT/od-wt-1027" rev-parse HEAD))"
  echo "           od-wt-1028 ($(git -C "$ROOT/od-wt-1028" rev-parse HEAD))"
  echo "           od-wt-1029 ($(git -C "$ROOT/od-wt-1029" rev-parse HEAD))"
  echo "date: $(date -u +%FT%TZ)"
  echo "python: $($PYBIN -V 2>&1)"
  echo "pytest: $($PY --version 2>&1 | head -1)"
  echo "node: $(node --version)"
  echo
  echo "Why this note exists"
  echo "Each PR-head core-shard receipt shows one failure the base receipt does not:"
  echo "  $T1"
  echo "The test asserts on <repo_root>/node_modules/three/LICENSE. node_modules is installed in the"
  echo "base worktree only; the PR worktrees have none, so the assertion fails there before any"
  echo "project code runs. The runs below repeat the test on each PR head with node_modules linked"
  echo "from the base worktree (the link is removed again afterwards)."
} > "$OUT"

for wt in od-wt-1027 od-wt-1028 od-wt-1029; do
  {
    echo
    echo "== $wt: $T1 with node_modules linked from od-wt-base =="
    echo "\$ ln -sfn $ROOT/od-wt-base/node_modules $ROOT/$wt/node_modules"
    echo "\$ pytest $T1 -q"
  } >> "$OUT"
  ln -sfn "$ROOT/od-wt-base/node_modules" "$ROOT/$wt/node_modules"
  (cd "$ROOT/$wt" && $PY "$T1" -q 2>&1) >> "$OUT"
  rm -f "$ROOT/$wt/node_modules"
  echo "node_modules link removed: $(test -e "$ROOT/$wt/node_modules" && echo no || echo yes)" >> "$OUT"
done

{
  echo
  echo "== od-wt-1027: the one further failure of its shard run =="
  echo "$T2"
  echo "Inside the shard run it failed once with ProjectError 409 session_expired"
  echo "(creation_projects._lease, lease expiry), which no code of this PR touches."
  echo "\$ pytest $T2 -q   # three runs on this head"
} >> "$OUT"
(cd "$ROOT/od-wt-1027" && for i in 1 2 3; do $PY "$T2" -q 2>&1 | tail -1; done) >> "$OUT"
{
  echo "\$ pytest $T2 -q   # one run on the base revision"
} >> "$OUT"
(cd "$ROOT/od-wt-base" && $PY "$T2" -q 2>&1 | tail -1) >> "$OUT"
echo "note written: $OUT"
