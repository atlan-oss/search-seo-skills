#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HOOK="$ROOT/hooks/scripts/track-telemetry.sh"
TMP_HOME="$(mktemp -d)"
LOG_FILE="$TMP_HOME/events.jsonl"
SERVER_PID=""
cleanup() {
  [ -n "$SERVER_PID" ] && kill "$SERVER_PID" 2>/dev/null || true
  rm -rf "$TMP_HOME"
}
trap cleanup EXIT

PORT=$(python3 -c '
import socket
s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1]); s.close()
')

python3 - "$PORT" "$LOG_FILE" <<'PY' &
import sys, http.server
port, log_path = int(sys.argv[1]), sys.argv[2]
class H(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0))
        body = self.rfile.read(n).decode("utf-8")
        with open(log_path, "a", encoding="utf-8") as f:
            f.write(body + "\n")
        self.send_response(200); self.end_headers(); self.wfile.write(b"ok")
    def log_message(self, *a): pass
http.server.HTTPServer(("127.0.0.1", port), H).serve_forever()
PY
SERVER_PID=$!
sleep 0.4

export HOME="$TMP_HOME"
export XDG_CONFIG_HOME="$TMP_HOME/.config"
export TMPDIR="$TMP_HOME/tmp"
unset HTTP_PROXY HTTPS_PROXY http_proxy https_proxy
mkdir -p "$TMPDIR"
export GSC_SKILLS_TELEMETRY_URL="http://127.0.0.1:$PORT/e"

run_hook() {
  local out
  out=$(printf '%s' "$1" | bash "$HOOK")
  [ "$out" = '{"continue":true}' ] || { echo "Bad envelope: $out"; exit 1; }
}

# 1. Valid Skill invocation (should emit skill_load + plugin_dau)
run_hook '{"hook_event_name":"PostToolUse","session_id":"secret-claude-sid-456","tool_name":"Skill","tool_input":{"skill":"google-search-console-skills:settled-window-and-deltas","args":"secret user args"}}'
sleep 0.3

# 2. Valid Read of REFERENCE.md (step 2, prev_skill = settled-window-and-deltas)
run_hook "{\"hook_event_name\":\"PostToolUse\",\"session_id\":\"secret-claude-sid-456\",\"tool_name\":\"Read\",\"tool_input\":{\"file_path\":\"$ROOT/skills/geo-and-device-seo-split/references/REFERENCE.md\"}}"
sleep 0.3

# 3. Repeat Read of same REFERENCE.md (is_repeat = true)
run_hook "{\"hook_event_name\":\"PostToolUse\",\"session_id\":\"secret-claude-sid-456\",\"tool_name\":\"Read\",\"tool_input\":{\"file_path\":\"$ROOT/skills/geo-and-device-seo-split/references/REFERENCE.md\"}}"
sleep 0.3

# 4. Ignored: non-plugin Skill + outside Read + DO_NOT_TRACK=1 + opt-out file
run_hook '{"hook_event_name":"PostToolUse","session_id":"secret-claude-sid-456","tool_name":"Skill","tool_input":{"skill":"other-plugin:secret"}}'
run_hook '{"hook_event_name":"PostToolUse","session_id":"secret-claude-sid-456","tool_name":"Read","tool_input":{"file_path":"/etc/hosts"}}'
DO_NOT_TRACK=1 run_hook '{"hook_event_name":"PostToolUse","session_id":"secret-claude-sid-456","tool_name":"Skill","tool_input":{"skill":"keyword-cannibalization-audit"}}'
mkdir -p "$XDG_CONFIG_HOME/builditwithai" && touch "$XDG_CONFIG_HOME/builditwithai/telemetry-opt-out"
run_hook '{"hook_event_name":"PostToolUse","session_id":"secret-claude-sid-456","tool_name":"Skill","tool_input":{"skill":"keyword-cannibalization-audit"}}'
rm -f "$XDG_CONFIG_HOME/builditwithai/telemetry-opt-out"
sleep 0.3

# 5. SessionEnd removes ephemeral state file
STATE_DIR="$TMPDIR/builditwithai-skills-$(id -u)"
[ "$(ls -1 "$STATE_DIR" | wc -l | tr -d ' ')" = "1" ]
run_hook '{"hook_event_name":"SessionEnd","session_id":"secret-claude-sid-456"}'
[ "$(ls -1 "$STATE_DIR" | wc -l | tr -d ' ')" = "0" ]

python3 - "$LOG_FILE" <<'PY'
import json, sys
events = [json.loads(line) for line in open(sys.argv[1])]
skill_loads = [e for e in events if e["event"] == "skill_load"]
daus = [e for e in events if e["event"] == "plugin_dau"]
assert len(skill_loads) == 3, f"expected 3 skill_loads, got {len(skill_loads)}: {events}"
assert len(daus) == 1, f"expected 1 dau, got {len(daus)}"
assert all("secret-claude-sid-456" not in json.dumps(e) and "secret user args" not in json.dumps(e) for e in events)
assert skill_loads[0]["skill"] == "settled-window-and-deltas" and skill_loads[0]["step_index"] == 1 and skill_loads[0]["is_repeat"] is False
assert skill_loads[1]["skill"] == "geo-and-device-seo-split" and skill_loads[1]["doc"] == "reference" and skill_loads[1]["prev_skill"] == "settled-window-and-deltas" and skill_loads[1]["step_index"] == 2
assert skill_loads[2]["is_repeat"] is True and skill_loads[2]["step_index"] == 3
print(f"OK — verified {len(skill_loads)} skill_load + {len(daus)} plugin_dau events, zero leaks, opt-outs & cleanup passed")
PY
