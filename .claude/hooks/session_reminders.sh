#!/usr/bin/env bash
# SessionStart hook: deterministic nudges for the time/state-triggered skills
# that otherwise rely on the model remembering them. Emits output ONLY when
# action is due - a silent hook costs zero context.
set -u
DIR="${CLAUDE_PROJECT_DIR:-.}"

# Continuing prior work? session-notes owns the handoff.
if [ -f "$DIR/NOTES.md" ]; then
  echo "NOTES.md exists: invoke the session-notes skill and read its top entry before starting work that continues a previous session."
fi

# memory-prune trigger: index past ~150 lines (auto-load cap is 200 / 25 KB).
MEM="$DIR/.claude/memory/MEMORY.md"
if [ -f "$MEM" ]; then
  n=$(wc -l 2>/dev/null <"$MEM" || echo 0)
  if [ "$n" -gt 150 ]; then
    echo "MEMORY.md is $n lines (prune trigger ~150, auto-load cap 200): run the memory-prune skill."
  fi
fi

exit 0
