# Project memory (Claude Code) - cross-device pattern

Claude Code's auto memory lives at a machine-local path
(`~/.claude/projects/<slug>/memory/`, slug = absolute repo path with `/` -> `-`,
so it STARTS with a dash, e.g. `-home-you-Programming-myrepo`). To make it
survive across machines, track this folder in the repo and symlink the
machine-local path onto it:

```bash
SLUG=$(pwd | sed 's#/#-#g')
mkdir -p ~/.claude/projects/"$SLUG"
M=~/.claude/projects/"$SLUG"/memory
if [ -d "$M" ] && [ ! -L "$M" ]; then     # machine already has real memory:
  cp -a "$M"/. .claude/memory/            #   migrate it into the repo copy
  mv "$M" "$M.pre-symlink.bak"            #   keep a backup, never delete
fi
ln -sfn "$(pwd)/.claude/memory" "$M"
```

After migrating an existing memory, review `git diff .claude/memory` before
committing (the copy overwrites repo files with the machine-local versions).
After the symlink, memory edits are written here and committed/pushed with the
repo. Conventions:

- `MEMORY.md` is the index: one line per memory. Hard cap 200 lines / 25 KB
  (only that much auto-loads per session); prune at ~150 lines (the
  `memory-prune` skill) so growth never hits the cliff. Detail goes in topic
  files.
- Topic files carry frontmatter (`name`, `description`, `metadata.type:
  user|feedback|project|reference`) and link related memories with `[[name]]`.
- SECURITY: never write credentials here. Grep this folder for secrets before
  every commit that touches it; redact with `<REDACTED-...>` placeholders and
  keep live secrets in untracked, gitignored files.
