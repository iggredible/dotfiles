#!/bin/bash
# Claude Code PreToolUse hook for the Bash tool.
#
# During an Iggybot task, blocks `git push` and `gh pr create` unless:
#   1. .claude/iggybot/evidence/ holds at least one file, and
#   2. path-check.sh finds no protected file changed without approval.
#
# It does nothing when the repository has no .claude/iggybot/task.md.
# Exit 2 blocks the command and returns the message on stderr to Claude.

input=$(cat)

command_text=$input
directory=""
if command -v jq >/dev/null 2>&1; then
  command_text=$(printf '%s' "$input" | jq -r '.tool_input.command // ""' 2>/dev/null)
  directory=$(printf '%s' "$input" | jq -r '.cwd // ""' 2>/dev/null)
fi

boundary='[^[:alnum:]_-]'
if ! printf '%s' "$command_text" |
  grep -Eq "(^|$boundary)(git[[:space:]]+push|gh[[:space:]]+pr[[:space:]]+create)($boundary|\$)"; then
  exit 0
fi

[ -n "$directory" ] || directory=${CLAUDE_PROJECT_DIR:-$PWD}
cd "$directory" 2>/dev/null || exit 0
top=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
state="$top/.claude/iggybot"
[ -f "$state/task.md" ] || exit 0

if [ -z "$(find "$state/evidence" -type f 2>/dev/null | head -n 1)" ]; then
  echo "Iggybot: push blocked. There is no verification evidence in .claude/iggybot/evidence/." >&2
  echo "Run the verify step and save the proof there first." >&2
  exit 2
fi

changed=$("$(dirname "$0")/path-check.sh")
status=$?
if [ "$status" -eq 3 ]; then
  echo "Iggybot: push blocked. Protected files changed without approval:" >&2
  echo "$changed" >&2
  echo "Show this list to the human. After a yes, add each path to .claude/iggybot/approved.txt." >&2
  exit 2
fi
if [ "$status" -ne 0 ]; then
  echo "Iggybot: push blocked. path-check.sh failed, so protected files could not be checked." >&2
  exit 2
fi

exit 0
