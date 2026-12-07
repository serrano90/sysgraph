#!/usr/bin/env bash
# After an edit to a spec, proto or architecture.yaml, warns the agent in one
# line if other services are affected. Prints nothing otherwise.
command -v sysgraph >/dev/null 2>&1 || exit 0

input="$(cat)"
file="$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
[ -n "$file" ] || exit 0

case "$file" in
  *architecture.yaml|*.proto|*openapi*.y*ml|*openapi*.json|*asyncapi*.y*ml|*asyncapi*.json|*/docs/adr/*.md) ;;
  *) exit 0 ;;
esac

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
warning="$(sysgraph impact --changed "$file" --one-line 2>/dev/null)" || exit 0
[ -n "$warning" ] || exit 0

# Feed the warning back to Claude without blocking the edit.
printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":%s}}\n' \
  "$(printf '%s' "sysgraph: $warning" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))' 2>/dev/null || printf '"sysgraph: other services may be affected"')"
exit 0
