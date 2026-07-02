#!/usr/bin/env bash
# PreToolUse(Bash) guard: when the project ships its own ./venv, bare
# python/python3 is almost always the wrong interpreter (missing packages,
# wrong version). Block it early with a pointer to the canonical one.
# No ./venv -> no opinion (exit 0).
cmd=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null) || exit 0
[ -x "${CLAUDE_PROJECT_DIR:-.}/venv/bin/python" ] || exit 0
case "$cmd" in
  python\ *|python3\ *|ipython\ *)
    echo "Blocked by .claude/hooks/guard_project_python.sh: this project has ./venv - run ./venv/bin/python instead of bare python/python3." >&2
    exit 2
    ;;
esac
exit 0
