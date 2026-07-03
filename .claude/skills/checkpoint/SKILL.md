---
name: checkpoint
description: Use when a unit of work is complete and verified - runs the quality gates and scientific-reasonability pass, then commits and pushes. Also invoke when the user says "commit this" or a work session is wrapping up.
---

# Checkpoint: verify -> reasonability -> commit -> push

## 1. Quality gates
- Format/lint: `pre-commit run --files <changed...>` if configured (black, ruff,
  pydoclint, darglint2), else the project's formatter directly.
- Tests: run the project's test command for anything touching library code; if
  no existing test exercises the changed code, write one before committing.
- LaTeX: if .tex changed, recompile and grep the log for undefined/multiply
  defined; the recompiled PDF is part of the commit.

## 2. Scientific reasonability pass (for results/plots/paper text)
Ask of the diff, and answer with evidence, not intuition:
- Are the numbers physically plausible (signs, units, orders of magnitude,
  conservation/normalization where applicable)?
- Do plots pass the science-plots verification (labels, normalizations, rendered
  legibility)?
- Were headline claims red-teamed (`red-team-result`)? If not, do that first.
- Does NOTES.md reflect this work (session-notes skill)?
If any answer is no, fix before committing - do not commit a result you cannot
defend.

## 3. Commit + push
- Stage the coherent unit only (no drive-by files); secrets scan anything under
  `.claude/memory/` or config files. The diff removes what it supersedes - no
  commented-out blocks or orphaned old versions left behind.
- Substantial or multi-file diff: dispatch `diff-reviewer` (fresh context)
  before committing; if the diff touches hot paths (training steps, event
  loops, large-array pipelines), dispatch `perf-reviewer` too. Fix or
  consciously reject each finding.
- Conventional message (`feat:`/`fix:`/`docs:`/`build:`) with the why in the body.
- Commit, then PUSH immediately. On a shared/protected branch, branch first and
  open a PR instead.
- If pre-commit hooks legitimately fight a generated/legacy file, prefer adding
  it to the hook excludes over `--no-verify`; use `--no-verify` only where the
  project has an established norm for it.
