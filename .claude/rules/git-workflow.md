# Git workflow

- Commit in small, verified units: after each piece of work passes its check, run
  the `checkpoint` skill (verify -> reasonability pass -> commit -> push). Do not
  let a working tree accumulate a day of unrelated changes.
- Push after committing; unpushed local commits are a single-disk risk and block
  cross-machine work.
- Descriptive conventional messages (`feat:`, `fix:`, `docs:`, `build:` ...) with
  the physics/why in the body, not just the what.
- Parallel or experimental work happens in a git worktree (`git worktree add` or
  the harness's worktree tool), one branch per line of work; review each diff
  before merging back. Never experiment directly on `main`.
- Never rewrite pushed history on shared branches; PRs for anything a
  collaborator relies on.
- Before any commit that touches results, plots, or paper text: the numbers were
  red-teamed (`red-team-result`), and compiled artifacts (.tex + .pdf + plots)
  are committed together so the repo never holds a stale compiled state.
