#!/usr/bin/env bash
# Instantiate ClaudePath into a project: copies .claude/ (never overwriting
# existing files), creates CLAUDE.md and .pre-commit-config.yaml from the
# templates if absent, and appends the .gitignore block.
# Usage: ./install.sh /path/to/project
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:?usage: install.sh /path/to/project}"
[ -d "$TARGET" ] || { echo "target '$TARGET' is not a directory" >&2; exit 1; }

# 1. Copy .claude/ without clobbering anything the project already has.
mkdir -p "$TARGET/.claude"
(cd "$SRC/.claude" && find . -type f) | while read -r f; do
  dest="$TARGET/.claude/$f"
  if [ -e "$dest" ]; then
    echo "keep    .claude/${f#./} (exists)"
  else
    mkdir -p "$(dirname "$dest")"
    cp "$SRC/.claude/$f" "$dest"
    echo "install .claude/${f#./}"
  fi
done
chmod +x "$TARGET/.claude/hooks/"*.sh 2>/dev/null || true

# 2. CLAUDE.md from template (only if the project has none).
if [ ! -e "$TARGET/CLAUDE.md" ]; then
  cp "$SRC/CLAUDE.md.template" "$TARGET/CLAUDE.md"
  echo "install CLAUDE.md  -> edit the <placeholders>"
else
  echo "keep    CLAUDE.md (exists)"
fi

# 3. Pre-commit stack (black, ruff, pydoclint, darglint2) if absent.
if [ ! -e "$TARGET/.pre-commit-config.yaml" ]; then
  cp "$SRC/pre-commit-config.yaml.template" "$TARGET/.pre-commit-config.yaml"
  echo "install .pre-commit-config.yaml  -> pip install pre-commit && pre-commit install"
else
  echo "keep    .pre-commit-config.yaml (exists)"
fi

# 4. .gitignore block (idempotent).
if ! grep -q "ClaudePath gitignore block" "$TARGET/.gitignore" 2>/dev/null; then
  cat >>"$TARGET/.gitignore" <<'EOF'

# ClaudePath gitignore block: track shared memory/settings/skills/agents/hooks,
# keep machine-local and secret bits out
.claude/*
!.claude/memory/
!.claude/settings.json
!.claude/skills/
!.claude/agents/
!.claude/hooks/
!.claude/rules/
# secrets live in untracked files only
secrets.py
*_secrets.py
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
  1. Edit the <placeholders> in CLAUDE.md (map, canonical commands).
  2. pip install pre-commit && pre-commit install    (in the project venv)
  3. Optional cross-device memory: see .claude/memory/README.md for the symlink.
  4. Delete anything that does not apply - unused instructions are context noise.
EOF
