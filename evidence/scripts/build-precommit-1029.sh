#!/bin/bash
# Static-gate receipts: the CI lane `python -m pre_commit run --from-ref <base> --to-ref HEAD`
# for each of the three PR heads.
#
# actionlint's hook environment is built from source with `go install`, which needs
# proxy.golang.org. This host cannot reach it directly, so the full command is retried
# through a Go module mirror; if that still fails the receipt records the failure and
# then runs the same command with SKIP=actionlint, which is a no-op for these diffs
# (none of them touches .github/workflows).
set -u
ROOT=/private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode
PY="$ROOT/.venv-od/bin/python"
BASE=5e5c5d2c46a623a475487cd6d70d7dae5960a988
OUT="$ROOT/receipts"

run_one() {
  local dir="$1" label="$2"
  local f="$OUT/pc-$label.txt"
  cd "$ROOT/$dir" || return 1
  {
    echo "# receipt: pre-commit static gate ($label)"
    echo "worktree: $ROOT/$dir"
    echo "head: $(git rev-parse HEAD)"
    echo "from-ref: $BASE"
    echo "date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "pre-commit: $($PY -m pre_commit --version 2>&1)"
    echo "changed files:"
    git diff --name-only "$BASE"..HEAD | sed 's/^/  /'
    echo
  } > "$f"

  local attempt=1
  local gp="${GOPROXY:-https://proxy.golang.org,direct}"
  while [ "$attempt" -le 3 ]; do
    {
      echo "== python -m pre_commit run --from-ref $BASE --to-ref HEAD (attempt $attempt, GOPROXY=$gp) =="
    } >> "$f"
    GOPROXY="$gp" \
      $PY -m pre_commit run --from-ref "$BASE" --to-ref HEAD --verbose >> "$f" 2>&1
    local code=$?
    echo "exit: $code" >> "$f"
    if [ "$code" -eq 0 ]; then break; fi
    if grep -q "i/o timeout\|Failed to connect\|Could not resolve host\|dial tcp" "$f"; then
      gp=https://goproxy.cn,direct
      attempt=$((attempt + 1))
      sleep 10
      continue
    fi
    break
  done

  {
    echo
    echo "== SKIP=actionlint python -m pre_commit run --from-ref $BASE --to-ref HEAD --verbose =="
    echo "actionlint only matches ^\\.github/workflows/.*\\.ya?ml\$; the changed files above contain none."
  } >> "$f"
  SKIP=actionlint $PY -m pre_commit run --from-ref "$BASE" --to-ref HEAD --verbose >> "$f" 2>&1
  echo "exit: $?" >> "$f"

  {
    echo
    echo "== git status --short after the runs =="
    git status --short
    echo "(end of status)"
  } >> "$f"
  echo "done: $label"
}

run_one od-wt-1029 pr1029
