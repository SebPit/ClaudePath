---
paths: ["**/*.py", "**/*.ipynb"]
---

# Code quality (Python)

- Clarity beats cleverness: a reader should follow the physics/logic without
  running the code. Descriptive names, small functions, no hidden state.
- Match the surrounding idiom (naming, comment density, structure); comments only
  for constraints the code cannot express, never to narrate the diff.
- Efficiency by construction: vectorize array work (numpy/torch), stream instead
  of accumulating when data is large, and never introduce silent O(N^2) on
  event-level loops. Claimed speedups require a measurement.
- New Python files pass the pre-commit stack cleanly (black, ruff --fix,
  pydoclint --style google, darglint2) - run `pre-commit run --files <changed>`
  if configured. Add legacy files to hook excludes rather than weakening rules
  for new code.
- Public functions get type annotations and Google-style docstrings with Args/
  Returns; module docstrings state what and why, plus a usage line for scripts.
- Bug fixes start from a failing test that reproduces the issue; new or changed
  numerical library functions get a fast pytest regression test (tiny fixed
  input, fixed seed, exact expected numbers). If `tests/` does not exist yet,
  create it - "no test suite" does not satisfy the checkpoint test gate.
- Notebooks: strip outputs before commit (nbstripout hook); restart-and-run-all
  before citing a notebook's results; promote reusable logic to a module
  instead of copy-pasting between notebooks.
- Dead code is DELETED, not kept around - git history is the archive. When
  replacing a function/script/config, remove the superseded version and its
  call sites in the same commit; no commented-out blocks, no `_old`/`_v2`
  parallel copies, no "just in case" branches. ruff's F rules catch unused
  imports/variables; superseded files and functions are on you.
