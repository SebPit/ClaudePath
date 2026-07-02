# Code quality

- Clarity beats cleverness: a reader should follow the physics/logic without
  running the code. Descriptive names, small functions, no hidden state.
- Match the surrounding idiom (naming, comment density, structure); comments only
  for constraints the code cannot express, never to narrate the diff.
- Efficiency by construction: vectorize array work (numpy/torch), stream instead
  of accumulating when data is large, and never introduce silent O(N^2) on
  event-level loops. Claimed speedups require a measurement.
- New Python files pass the repo's pre-commit stack (black, ruff --fix, pydoclint,
  darglint2, Google docstring style) cleanly - if the project lacks
  `.pre-commit-config.yaml`, copy `pre-commit-config.yaml.template` from ClaudePath
  and run `pre-commit install`. Add legacy files to hook excludes rather than
  weakening rules for new code.
- Public functions get type annotations and Google-style docstrings with Args/
  Returns; module docstrings state what and why, plus a usage line for scripts.
