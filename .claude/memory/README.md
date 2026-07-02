# Project memory (Claude Code) - cross-device pattern

Claude Code's auto memory lives at a machine-local path by default
(`~/.claude/projects/<project>/memory/`; not shared across machines). To make
it survive across machines, point it at this tracked folder instead.
`install.sh` does this for you (re-run it on each new machine; it also
migrates any memory the machine already has). By hand: on each machine, set
in `.claude/settings.local.json` (machine-local, gitignored):

```json
{ "autoMemoryDirectory": "/absolute/path/to/repo/.claude/memory" }
```

The value must be an absolute path (or start with `~/`) - which is why it
cannot go in the shared settings.json - and takes effect after you accept the
workspace trust dialog. If the machine already has real memory at the default
path, migrate it first and review what you are about to commit:

```bash
cp -a ~/.claude/projects/<project>/memory/. .claude/memory/
git diff .claude/memory    # the copy overwrites repo files with local versions
```

Legacy fallback (Claude Code versions without `autoMemoryDirectory`): run the
migrate `cp` above first, then symlink the machine-local path onto this
folder. Run it from the MAIN checkout root,
never from a subdirectory or a `.claude/worktrees/` checkout - the slug below
is derived from `$(pwd)`, and a worktree checkout can be auto-removed, leaving
the symlink dangling:

```bash
SLUG=$(pwd | sed 's#[^A-Za-z0-9-]#-#g')   # ALL non-alphanumerics become '-'
M=~/.claude/projects/"$SLUG"/memory
[ -d "$M" ] && [ ! -L "$M" ] && mv "$M" "$M.pre-symlink.bak"   # keep a backup
mkdir -p ~/.claude/projects/"$SLUG" && ln -sfn "$(pwd)/.claude/memory" "$M"
```

With either setup, memory edits land here and are committed/pushed with the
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
