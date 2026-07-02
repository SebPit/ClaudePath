#!/usr/bin/env bash
# Instantiate ClaudePath into a project: copies .claude/ (never overwriting
# existing files unless --force), creates CLAUDE.md, .pre-commit-config.yaml
# and .worktreeinclude from the templates if absent (--force overwrites
# CLAUDE.md and .claude/ files; it never touches .pre-commit-config.yaml,
# .worktreeinclude, or your .gitignore beyond the block).
# Usage: ./install.sh [--force] /path/to/project
set -euo pipefail

FORCE=0
TARGET=""
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    *) TARGET="$arg" ;;
  esac
done
SRC="$(cd "$(dirname "$0")" && pwd)"
: "${TARGET:?usage: install.sh [--force] /path/to/project}"
[ -d "$TARGET" ] || { echo "target '$TARGET' is not a directory" >&2; exit 1; }

# 1. Copy .claude/ (with --force: overwrite; else never clobber).
mkdir -p "$TARGET/.claude"
(cd "$SRC/.claude" && find . -type f) | while IFS= read -r f; do
  dest="$TARGET/.claude/$f"
  if [ -e "$dest" ] && [ "$FORCE" -eq 0 ]; then
    echo "keep    .claude/${f#./} (exists; --force to overwrite)"
  else
    mkdir -p "$(dirname "$dest")"
    [ -e "$dest" ] && echo "force   .claude/${f#./}" || echo "install .claude/${f#./}"
    cp "$SRC/.claude/$f" "$dest"
  fi
done
chmod +x "$TARGET/.claude/hooks/"*.sh 2>/dev/null || true

# 2. CLAUDE.md from template (if absent, or --force).
if [ ! -e "$TARGET/CLAUDE.md" ] || [ "$FORCE" -eq 1 ]; then
  [ -e "$TARGET/CLAUDE.md" ] && echo "force   CLAUDE.md  -> edit the <placeholders>" || echo "install CLAUDE.md  -> edit the <placeholders>"
  cp "$SRC/CLAUDE.md.template" "$TARGET/CLAUDE.md"
else
  echo "keep    CLAUDE.md (exists; --force to overwrite)"
fi

# 3. Pre-commit stack (black, ruff, pydoclint, darglint2) if absent.
if [ ! -e "$TARGET/.pre-commit-config.yaml" ]; then
  cp "$SRC/pre-commit-config.yaml.template" "$TARGET/.pre-commit-config.yaml"
  echo "install .pre-commit-config.yaml  -> pip install pre-commit && pre-commit install"
else
  echo "keep    .pre-commit-config.yaml (exists)"
fi

# 4. .worktreeinclude (gitignored files copied into new claude -w worktrees).
if [ ! -e "$TARGET/.worktreeinclude" ]; then
  cp "$SRC/.worktreeinclude.template" "$TARGET/.worktreeinclude"
  echo "install .worktreeinclude"
else
  echo "keep    .worktreeinclude (exists)"
fi

# 5. .gitignore block (idempotent).
if ! grep -q "ClaudePath gitignore block" "$TARGET/.gitignore" 2>/dev/null; then
  cat >>"$TARGET/.gitignore" <<'EOF'

# ClaudePath gitignore block: track shared memory/settings/skills/agents/hooks,
# keep machine-local and secret bits out. NOTE: '.claude/*' ignores any NEW
# .claude/ subdirectory until it is added to the negation list below.
.claude/*
!.claude/memory/
!.claude/settings.json
!.claude/skills/
!.claude/agents/
!.claude/hooks/
!.claude/rules/
!.claude/commands/
!.claude/CLAUDE.md
# native worktrees (.claude/worktrees/) stay ignored via '.claude/*' above
# secrets live in untracked files only (keep in sync with the Read deny list
# in .claude/settings.json)
secrets.py
*_secrets.py
secrets/
.env
.env.*
# personal, per-machine overrides
CLAUDE.local.md
EOF
  echo "append  .gitignore block"
else
  echo "keep    .gitignore block (present)"
fi

cat <<'EOF'

Done. Next steps:
  1. Edit the <placeholders> in CLAUDE.md (map, canonical commands) and delete
     anything that does not apply - unused instructions are context noise.
  2. Commit the setup - it only syncs between your devices once it is pushed:
     git add .claude CLAUDE.md .gitignore .pre-commit-config.yaml .worktreeinclude
     git commit -m 'build: add Claude Code setup' && git push
  3. pip install pre-commit && pre-commit install    (in the project venv)
  4. If your interpreter is not ./venv/bin/python (conda/uv/poetry), update the
     Bash allow rule in .claude/settings.json AND the venv check in
     .claude/hooks/guard_project_python.sh.
  5. Optional cross-device memory: see .claude/memory/README.md
     (autoMemoryDirectory in settings.local.json).
  6. Parallel work: 'claude -w <topic>' gives an isolated worktree; edit
     .worktreeinclude to control which gitignored files follow you into it.
EOF
