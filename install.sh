#!/usr/bin/env bash
# Instantiate ClaudePath into a project: copies .claude/ (never overwriting
# existing files unless --force), creates CLAUDE.md, .pre-commit-config.yaml
# and .worktreeinclude from the templates if absent, and sets up auto memory
# for this machine (.claude/settings.local.json; re-run on each new machine).
# --force overwrites CLAUDE.md and .claude/ files; it never touches
# .pre-commit-config.yaml, .worktreeinclude, settings.local.json, or your
# .gitignore beyond the block.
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
# Never ship machine-local settings or the source checkout's own memory
# content (only the memory README is distributable).
(cd "$SRC/.claude" && find . -type f ! -name settings.local.json \
    \( ! -path "./memory/*" -o -name README.md \)) | while IFS= read -r f; do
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

# 5. Set up auto memory: point it at the tracked .claude/memory so it syncs
#    with the repo. Machine-local absolute path -> settings.local.json
#    (gitignored); takes effect after the workspace trust dialog.
ABS_TARGET="$(cd "$TARGET" && pwd)"
LOCAL_SETTINGS="$TARGET/.claude/settings.local.json"
MEM_NOTE="Auto memory is set up (machine-local settings.local.json; active after you
accept the workspace trust dialog - re-run this installer on each new machine)."
if [ ! -e "$LOCAL_SETTINGS" ]; then
  printf '{\n  "autoMemoryDirectory": "%s/.claude/memory"\n}\n' "$ABS_TARGET" >"$LOCAL_SETTINGS"
  echo "install .claude/settings.local.json (autoMemoryDirectory -> .claude/memory)"
elif grep -q autoMemoryDirectory "$LOCAL_SETTINGS"; then
  echo "keep    .claude/settings.local.json (autoMemoryDirectory present)"
else
  echo "keep    .claude/settings.local.json (exists without autoMemoryDirectory)"
  MEM_NOTE="Auto memory NOT set up: .claude/settings.local.json exists without
autoMemoryDirectory - add it yourself (see .claude/memory/README.md)."
fi

# 5b. Migrate memory this machine already has at the default location (copy
#     file-by-file, never overwrite repo files, never delete the original).
SLUG="$(printf '%s' "$ABS_TARGET" | sed 's#[^A-Za-z0-9-]#-#g')"
DEFAULT_MEM="$HOME/.claude/projects/$SLUG/memory"
if [ -d "$DEFAULT_MEM" ] && [ ! -L "$DEFAULT_MEM" ]; then
  (cd "$DEFAULT_MEM" && find . -type f) | while IFS= read -r f; do
    dest="$TARGET/.claude/memory/${f#./}"
    if [ ! -e "$dest" ]; then
      mkdir -p "$(dirname "$dest")"
      cp "$DEFAULT_MEM/$f" "$dest"
      echo "migrate .claude/memory/${f#./} (from machine-local memory; review before committing)"
    fi
  done
fi

# 6. .gitignore block (idempotent).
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

Done. Remaining manual steps:
  1. Edit the <placeholders> in CLAUDE.md (map, canonical commands) and delete
     anything that does not apply - unused instructions are context noise.
  2. Commit the setup - it only syncs between your devices once it is pushed:
     git add .claude CLAUDE.md .gitignore .pre-commit-config.yaml .worktreeinclude
     git commit -m 'build: add Claude Code setup' && git push
  3. pip install pre-commit && pre-commit install    (in the project venv)
  4. If your interpreter is not ./venv/bin/python (conda/uv/poetry), update the
     Bash allow rule in .claude/settings.json AND the venv check in
     .claude/hooks/guard_project_python.sh.
EOF
echo "$MEM_NOTE"
cat <<'EOF'
Parallel work: 'claude -w <topic>'; .worktreeinclude controls which gitignored
files follow you into a worktree.
EOF
