#!/bin/bash
# Exact-head CLI walkthrough for the motion inspect busy/recovery flow.
set -u
WORK=/home/ubuntu/work/od-prs-1027-1029
WT="$WORK/replay/1027"
ROOT=$(mktemp -d /tmp/od-inspect-demo-XXXXXX)
PORT=18211
OUT="$WORK/evidence-work/receipts/pr1027-cli-inspect-busy-recovery.txt"
LOG="$WORK/tmp/inspect-demo-server.log"
mkdir -p "$WORK/bin" "$WORK/tmp" "$(dirname "$OUT")"

cat > "$WORK/bin/opendirector" <<EOF
#!/bin/sh
exec "$WORK/venv/bin/python" -c 'from opendirector.cli import main; main()' "\$@"
EOF
chmod +x "$WORK/bin/opendirector"

export PYTHONPATH="$WT:$WT/packages/core/src:$WT/apps/api/src"
export PATH="$WORK/bin:$PATH"
export OPENDIRECTOR_API_URL="http://127.0.0.1:$PORT"
export OPENDIRECTOR_LANGUAGE=zh-CN
export OPENDIRECTOR_CHROME_BIN="$HOME/.cache/ms-playwright/chromium_headless_shell-1248/chrome-headless-shell-linux64/chrome-headless-shell"

cleanup() {
  if [ -n "${SERVER_PID:-}" ]; then kill "$SERVER_PID" 2>/dev/null || true; fi
  wait 2>/dev/null || true
  rm -rf "$ROOT"
}
trap cleanup EXIT

"$WORK/venv/bin/python" "$WORK/evidence-work/scripts/inspect-demo-server.py" \
  --root "$ROOT" --port "$PORT" > "$LOG" 2>&1 &
SERVER_PID=$!
ready=0
for _ in $(seq 1 100); do
  if curl -sf -H 'X-OpenDirector-Request: 1' "http://127.0.0.1:$PORT/api/creation-test-health" >/dev/null; then
    ready=1; break
  fi
  sleep 0.2
done
if [ "$ready" != 1 ]; then
  echo "demo server failed to start" >&2
  cat "$LOG" >&2
  exit 1
fi

PROJECT=$(python3 -c 'import uuid; print(uuid.uuid4())')
export OPENDIRECTOR_PROJECT_ID="$PROJECT"
CREATE=$(python3 - "$PROJECT" <<'PY'
import json, sys, uuid
project = sys.argv[1]
print(json.dumps({
    "commandId": str(uuid.uuid4()), "projectId": project,
    "type": "project.create", "payload": {"name": "Inspect busy recovery demo"},
}))
PY
)
CREATE_RESP=$(curl -sS -w '\n%{http_code}' -X POST \
  "http://127.0.0.1:$PORT/api/creation/projects/$PROJECT/commands" \
  -H 'X-OpenDirector-Request: 1' -H 'Content-Type: application/json' -d "$CREATE")
CREATE_CODE=$(printf '%s' "$CREATE_RESP" | tail -n1)

SAVE_OUT=$("$WORK/bin/opendirector" motion save-files --create \
  --html '<h1 data-clip-id="t1">Hi</h1>' --width 640 --height 360 --fps 30 --duration 1 2>&1)
SAVE_RC=$?
EDITOR=$(printf '%s' "$SAVE_OUT" | python3 -c 'import json,sys
try:
    d=json.load(sys.stdin); print(d.get("editorId", ""))
except Exception:
    print("")')
if [ -z "$EDITOR" ]; then
  echo "could not create motion editor" >&2
  echo "$SAVE_OUT" >&2
  exit 1
fi

{
  echo "# receipt: pr1027 CLI user-visible busy/recovery walkthrough"
  echo "head: $(git -C "$WT" rev-parse HEAD)"
  echo "head tree: $(git -C "$WT" rev-parse HEAD^{tree})"
  echo "base (upstream/main): fe35a312d64417b3de53210f93e92073dce9978c"
  echo "base tree: 8a6aceae1ffe198ad40f12ad586840cb07978b85"
  echo "server host: $(hostname)"
  echo "date: $(date -u +%FT%TZ)"
  echo "python: $("$WORK/venv/bin/python" -V 2>&1)"
  echo "node: $(node --version)"
  echo "display/locale: CLI stdout, OPENDIRECTOR_LANGUAGE=zh-CN"
  echo "project: $PROJECT"
  echo "editor: $EDITOR (motion save-files --create, rc=$SAVE_RC; command status $CREATE_CODE)"
  echo
  echo "== hold all 3 Chrome render slots for 25s (real running exports fixture) =="
  HOLD_START=$(date +%s%3N)
  HOLD=$(curl -sS -X POST "http://127.0.0.1:$PORT/api/demo/hold-slots?seconds=25" \
    -H 'X-OpenDirector-Request: 1')
  echo "POST /api/demo/hold-slots?seconds=25 -> $HOLD"
  echo
  echo "== user runs: opendirector motion inspect --editor-id $EDITOR --count 2 =="
  START=$(date +%s%3N)
  BUSY_OUT=$(OPENDIRECTOR_LANGUAGE=zh-CN "$WORK/bin/opendirector" motion inspect \
    --editor-id "$EDITOR" --count 2 2>&1)
  BUSY_RC=$?
  END=$(date +%s%3N)
  echo "exit=$BUSY_RC elapsed=$((END-START))ms"
  echo "$BUSY_OUT"
  echo
  echo "== wait for the slot hold to release, then rerun the same CLI =="
  REMAIN=$(python3 -c "import time; print(max(0.5, ($HOLD_START + 26500 - int(time.time()*1000))/1000))")
  echo "waiting ${REMAIN}s for held slots to release"
  sleep "$REMAIN"
  echo "== user runs: opendirector motion inspect --editor-id $EDITOR --count 3 =="
  START=$(date +%s%3N)
  REC_OUT=$(OPENDIRECTOR_LANGUAGE=zh-CN "$WORK/bin/opendirector" motion inspect \
    --editor-id "$EDITOR" --count 3 2>&1)
  REC_RC=$?
  END=$(date +%s%3N)
  echo "exit=$REC_RC elapsed=$((END-START))ms"
  echo "$REC_OUT"
} > "$OUT" 2>&1

# Verify the captured outputs encode the two expected user-visible outcomes.
python3 - "$OUT" <<'PY'
import json, sys
text = open(sys.argv[1]).read()
assert "exit=1 " in text, "busy CLI did not exit 1"
assert '"errorCode":"motion_inspect_busy"' in text, "busy code missing"
assert "排队期限" in text or "motion_inspect_busy" in text, "busy message missing"
assert "exit=0 " in text, "recovery CLI did not exit 0"
assert '"ok":true' in text, "recovery was not ok"
assert '"frames":[' in text, "recovery frames missing"
print("CLI receipt verified:", sys.argv[1])
PY
