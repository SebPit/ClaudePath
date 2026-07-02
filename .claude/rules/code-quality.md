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
