#!/bin/bash
# Blocks Claude from editing files while the repo is on main/master.
# Registered in .claude/settings.json as a PreToolUse hook on Edit|Write|MultiEdit.
# Exit code 2 blocks the tool call; the message on stderr is shown to Claude.

cat >/dev/null  # discard the hook's JSON input

CURRENT_BRANCH=$(git -C "${CLAUDE_PROJECT_DIR:-.}" branch --show-current 2>/dev/null)

if [ "$CURRENT_BRANCH" = "main" ] || [ "$CURRENT_BRANCH" = "master" ]; then
  echo "BLOCKED: the repo is on '$CURRENT_BRANCH'. Create a feature branch first: git checkout -b feature/F0X-feature-name" >&2
  exit 2
fi

exit 0
