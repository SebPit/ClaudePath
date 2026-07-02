# Git workflow

- Commit in small, verified units via the `checkpoint` skill; do not let a
  working tree accumulate a day of unrelated changes.
- Push after committing (the push itself is permission-gated; see settings
  `ask`); unpushed local commits are a single-disk risk and block cross-machine
  work.
- Descriptive conventional messages (`feat:`, `fix:`, `docs:`, `build:` ...)
  with the why in the body, not just the what.
- Parallel or experimental work happens in a git worktree (`git worktree add`
  or the harness's worktree tool), one branch per line of work; review each
  diff before merging back. Never experiment directly on `main`.
- Never rewrite pushed history on shared branches; PRs for anything a
  collaborator relies on.
