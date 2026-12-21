#!/bin/bash
# Lists changed files that match .claude/iggybot/protected.txt and are not in approved.txt.
#
# Usage: path-check.sh [base-branch]
# Exit 0: no protected file changed. Exit 3: at least one did, printed one per line.
# Exit 1: not a git repository, or no base branch to compare with.
#
# protected.txt holds one shell pattern per line. "*" also matches "/". "#" starts a comment.
set -u

top=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "path-check: not a git repository" >&2; exit 1; }
cd "$top" || exit 1

# In a linked worktree, untracked project files live in the main checkout.
main=$(cd "$(git rev-parse --git-common-dir)/.." 2>/dev/null && pwd)

protected=""
for root in "$top" "$main"; do
  if [ -n "$root" ] && [ -f "$root/.claude/iggybot/protected.txt" ]; then
    protected="$root/.claude/iggybot/protected.txt"
    break
  fi
done
[ -n "$protected" ] || exit 0

approved="$top/.claude/iggybot/approved.txt"

base=${1:-${IGGYBOT_BASE:-}}
if [ -z "$base" ]; then
  for candidate in main master; do
    if git rev-parse --verify --quiet "$candidate" >/dev/null; then
      base=$candidate
      break
    fi
  done
fi
[ -n "$base" ] || { echo "path-check: no base branch found; pass one as the first argument" >&2; exit 1; }
fork=$(git merge-base HEAD "$base" 2>/dev/null) || { echo "path-check: cannot compare with $base" >&2; exit 1; }

hits=0
while IFS= read -r file; do
  [ -n "$file" ] || continue

  # Iggybot's own runtime state is never a protected change.
  case "$file" in
    .claude/iggybot/task.md | .claude/iggybot/approved.txt | .claude/iggybot/verdicts.tsv) continue ;;
    .claude/iggybot/evidence/* | .claude/iggybot/done/*) continue ;;
  esac

  if [ -f "$approved" ] && grep -Fxq -- "$file" "$approved"; then
    continue
  fi

  while IFS= read -r pattern; do
    pattern=${pattern%%#*}
    pattern=$(printf '%s' "$pattern" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
    [ -n "$pattern" ] || continue
    # shellcheck disable=SC2254
    case "$file" in
      $pattern)
        echo "$file"
        hits=1
        break
        ;;
    esac
  done <"$protected"
done <<EOF
$({
  git diff --name-only --no-renames "$fork"
  git ls-files --others --exclude-standard
} | sort -u)
EOF

[ "$hits" -eq 0 ] || exit 3
exit 0
