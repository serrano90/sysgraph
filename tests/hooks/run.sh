#!/usr/bin/env bash
# Tests for the plugin's hook scripts. No network and no AI calls.
# Usage: tests/hooks/run.sh
set -u

root="$(cd "$(dirname "$0")/../.." && pwd)"
scripts="$root/plugins/sysgraph/scripts"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

pass=0
fail=0

check() { # name, expected, actual
  if [ "$2" = "$3" ]; then
    pass=$((pass + 1)); printf 'ok   %s\n' "$1"
  else
    fail=$((fail + 1)); printf 'FAIL %s\n     expected: %s\n     actual:   %s\n' "$1" "$2" "$3"
  fi
}

# A stand-in `sysgraph` whose output each test sets through STUB_OUT.
mkdir -p "$tmp/bin" "$tmp/nobin"
cat > "$tmp/bin/sysgraph" <<'STUB'
#!/bin/sh
printf '%s' "${STUB_OUT:-}"
exit "${STUB_EXIT:-0}"
STUB
chmod +x "$tmp/bin/sysgraph"

# PATH without sysgraph: only the system tools the scripts need.
for tool in bash sh cat sed head printf python3 dirname env; do
  src="$(command -v "$tool" 2>/dev/null)" && ln -sf "$src" "$tmp/nobin/$tool"
done

with_cli="$tmp/bin:$PATH"
without_cli="$tmp/nobin"
edit() { printf '{"tool_name":"Edit","tool_input":{"file_path":"%s"}}' "$1"; }

# --- spec-impact.sh ---------------------------------------------------------
out="$(edit /repo/openapi/orders.yaml | PATH="$without_cli" "$scripts/spec-impact.sh")"; code=$?
check "spec-impact: silent without the CLI" "0:" "$code:$out"

out="$(edit /repo/src/app.ts | STUB_OUT="should not appear" PATH="$with_cli" "$scripts/spec-impact.sh")"; code=$?
check "spec-impact: silent for a non-spec file" "0:" "$code:$out"

out="$(edit /repo/openapi/orders.yaml | STUB_OUT="" PATH="$with_cli" "$scripts/spec-impact.sh")"; code=$?
check "spec-impact: silent when nothing is affected" "0:" "$code:$out"

out="$(edit /repo/openapi/orders.yaml | STUB_OUT="x" STUB_EXIT=1 PATH="$with_cli" "$scripts/spec-impact.sh")"; code=$?
check "spec-impact: silent when the CLI fails" "0:" "$code:$out"

out="$(printf 'not json' | STUB_OUT="x" PATH="$with_cli" "$scripts/spec-impact.sh")"; code=$?
check "spec-impact: silent on unreadable input" "0:" "$code:$out"

msg='orders-http affects "checkout-web" (team-web)'
for f in /repo/openapi/orders.yaml /repo/api/asyncapi.yml /repo/proto/pay.proto /repo/architecture.yaml /repo/docs/adr/0001-x.md; do
  out="$(edit "$f" | STUB_OUT="$msg" PATH="$with_cli" "$scripts/spec-impact.sh")"
  got="$(printf '%s' "$out" | python3 -c 'import json,sys; d=json.load(sys.stdin)["hookSpecificOutput"]; print(d["hookEventName"] + "|" + d["additionalContext"])' 2>&1)"
  check "spec-impact: warns for ${f##*/}" "PostToolUse|sysgraph: $msg" "$got"
done

# --- session-card.sh --------------------------------------------------------
out="$(PATH="$without_cli" "$scripts/session-card.sh")"; code=$?
check "session-card: silent without the CLI" "0:" "$code:$out"

out="$(STUB_OUT="orders (team-checkout)" PATH="$with_cli" CLAUDE_PROJECT_DIR="$tmp" "$scripts/session-card.sh")"; code=$?
check "session-card: prints the card" "0:orders (team-checkout)" "$code:$out"

out="$(STUB_OUT="" STUB_EXIT=1 PATH="$with_cli" CLAUDE_PROJECT_DIR="$tmp" "$scripts/session-card.sh")"; code=$?
check "session-card: exits 0 when the CLI fails" "0:" "$code:$out"

printf '\n%d passed, %d failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
