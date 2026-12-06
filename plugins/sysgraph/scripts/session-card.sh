#!/usr/bin/env bash
# Adds the 300-token repo card to the session context.
# Silent when sysgraph is not installed or the repo has not been scanned.
command -v sysgraph >/dev/null 2>&1 || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
sysgraph card --max-tokens 300 2>/dev/null || true
exit 0
