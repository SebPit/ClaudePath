---
paths: ["**/*.tex", "**/*.qmd", "**/*.rst"]
---

# Scientific writing (papers, notes)

- Paper and lecture-note text (prose, captions) follows the group's writing style in
  the `paper-writing-style` skill: load it before writing or revising such text.
- Every symbol is defined at or before first use; no undeclared variables in any
  equation. When introducing notation, state its type/range and units.
- Notation is consistent document-wide (one symbol per quantity, one quantity per
  symbol); maintain and respect the document's notation conventions rather than
  inventing per-section variants.
- Formula-first, minimal jargon: no term of art (aleatoric/epistemic, conformal,
  Bernstein-von Mises, ...) unless the object is both defined in the text and
  actually used/plotted.
- Numbers in prose trace to a script/file that produced them; direction-of-effect
  statements (wider/narrower, over/under-covers) were verified numerically, not
  by eye.
- After editing any .tex: recompile (latexmk -pdf, or pdflatex x3), grep the .log
  for `undefined` / `multiply defined`, and commit the .tex with the recompiled
  .pdf together.
