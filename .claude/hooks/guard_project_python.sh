#!/usr/bin/env bash
# PreToolUse(Bash) guard: when the project ships its own ./venv, bare
# python/python3/ipython is almost always the wrong interpreter (missing
# packages, wrong version). Best-effort: matches the interpreter at the start
# of any shell segment (handles `cd x && python y.py`, `time python ...`,
# `VAR=1 python ...`, bare `python`); paths like ./venv/bin/python never match.
# No ./venv -> no opinion. Adapt the venv check for conda/uv projects.
cmd=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)
if [ -z "$cmd" ]; then
  # python3 missing or unparsable input: fail open, but visibly.
  echo "guard_project_python.sh: could not parse hook input (python3 missing?); guard skipped" >&2
  exit 0
fi
[ -x "${CLAUDE_PROJECT_DIR:-.}/venv/bin/python" ] || exit 0
if printf '%s\n' "$cmd" | tr '&;|' '\n' \
  | sed -E 's/^[[:space:]]+//; s/^([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]+[[:space:]]+)+//; s/^(time|nice|nohup)[[:space:]]+//' \
  | grep -qE '^(python[0-9.]*|ipython)([[:space:]]|$)'; then
  echo "Blocked by .claude/hooks/guard_project_python.sh: this project has ./venv - run ./venv/bin/python instead of bare python/python3." >&2
  exit 2
fi
exit 0
