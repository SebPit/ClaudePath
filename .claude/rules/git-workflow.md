# Git workflow

- Commit in small, verified units via the `checkpoint` skill; do not let a
  working tree accumulate a day of unrelated changes.
- Push after committing (the push itself is permission-gated; see settings
  `ask`); unpushed local commits are a single-disk risk and block cross-machine
  work.
- Descriptive conventional messages (`feat:`, `fix:`, `docs:`, `build:` ...)
  with the why in the body, not just the what.
- Parallel or experimental work happens in a worktree (`claude -w <name>`; see
  below), one branch per line of work; review each diff with a fresh-context
  `diff-reviewer` pass before merging back. Never experiment directly on `main`.
- Never rewrite pushed history on shared branches; PRs for anything a
  collaborator relies on.

## Worktrees (parallel sessions - Anthropic's multi-Claude pattern)
- `claude --worktree <name>` (or `claude -w <name>`) creates an isolated
  worktree at `.claude/worktrees/<name>/` on branch `worktree-<name>` and starts
  the session inside it; omit the name for an auto-generated one.
- New worktrees branch from origin's default HEAD (a clean tree matching the
  remote); set `"worktree": {"baseRef": "head"}` in settings to branch from the
  local HEAD instead. `claude --worktree "#1234"` branches from a PR - the
  review-someone-else's-work path.
- `.worktreeinclude` (repo root, gitignore syntax) lists gitignored files
  (`.env`, local config) that get COPIED into each new worktree so it runs out
  of the box.
- Clean exits auto-remove the worktree and branch; dirty exits prompt
  keep-or-remove. `git worktree list` shows what is live. `.claude/worktrees/`
  stays untracked (the `.gitignore` block's `.claude/*` covers it).
- Subagents can set `isolation: worktree` in their frontmatter to run in a
  disposable worktree; deliberately NOT set on `diff-reviewer`/`result-verifier`,
  which must see the CURRENT working tree.
- Manual fallback (non-Claude tooling): `git worktree add ../<repo>-<topic> -b
  <topic>`; finish with `git worktree remove` + `git branch -d <topic>`.

### Optional: bare-repo layout (community pattern, not Anthropic-documented)
- No checkout is "the" checkout - every branch is a sibling worktree:
  `git clone --bare <url> <repo>/.bare && echo "gitdir: ./.bare" > <repo>/.git`,
  then `cd <repo> && git config remote.origin.fetch
  "+refs/heads/*:refs/remotes/origin/*" && git fetch` (bare clones lack the
  fetch refspec - the classic gotcha), then `git worktree add main` and one
  worktree per long-lived branch.
- Converting an existing clone: re-clone into the bare layout, then move the
  untracked state over (`.env`, `venv/`, `CLAUDE.local.md`,
  `.claude/settings.local.json`); do not attempt in-place surgery on `.git`.
- `claude -w` still works inside any worktree of this layout (nests under that
  worktree's `.claude/worktrees/`).
