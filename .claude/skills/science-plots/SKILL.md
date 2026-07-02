---
name: science-plots
description: Use when creating or editing any scientific figure (histograms, distributions, calibration curves, comparisons) - publication conventions for labels, layout, verification, and reasonability.
---

# Scientific plotting conventions

## Labels and layout
- Axis labels are MATH-MODE LaTeX for physical quantities ($p_{T,\ell}$
  $[\mathrm{GeV}]$, $\eta_\nu$, $\sigma_{\mathrm{stat}}$) - never raw feature
  keys (`eta_lZ0`) or code identifiers on an axis. Units inside the math as
  `\;[\mathrm{GeV}]`.
- ONE observable per figure; grids are assembled at the document level (LaTeX
  3x3, markdown side-by-side), not inside matplotlib. Histograms are step LINES
  (never filled bars) over a shaded reference where one exists.
- When comparing to a reference (truth, data, baseline), add a lower panel with
  the ratio or relative deviation (3:1 height ratio, hspace=0, shared x, dashed
  guide at 0 or 1); frameless legends; save with `bbox_inches="tight"`.
- Periodic observables (angles) are wrapped into [-pi, pi) via
  `mod(x + pi, 2pi) - pi` and histogrammed on fixed full-range edges - never
  data-percentile edges that cut through a boundary peak (unwrapped model output
  silently loses mass past the edge and fakes an outer-bin deficit).
- Keep one reusable plotting function in the project's plotting module (see the
  CLAUDE.md Map for where it lives) and call it from thin scripts; do not
  re-implement the figure per script.
- Deliverables for LaTeX pipelines: ONE multipage PDF per plot family
  (`PdfPages`), one figure per page; LaTeX pulls single pages via
  `\includegraphics[page=N]`. Do not ship PNGs - render temporary ones only to
  inspect your own output - and remove superseded plot files when regenerating.
  For markdown/notebook pipelines: SVG (or PNG at 2x display DPI) per figure.

## Fonts, ticks and colors
- Size fonts for the FINAL rendered width: a 14 pt label on a 6-inch figure shown
  at 0.3\textwidth reads as ~5 pt. Verify legibility on the rendered in-document
  page, not the standalone plot.
- Tick labels stay compact: offset scientific notation (`1e5`) instead of raw big
  numbers like 800000 - `ax.ticklabel_format(axis="y", style="sci", scilimits=(0, 3))`
  on linear axes.
- Colors: use a colorblind-safe cycle for distinct series; reserve black/gray for
  references; log-y for steeply falling spectra.

## Verification before committing (never skip)
1. Run the script and LOOK at the output (render PDF -> temporary PNG if needed).
2. Reasonability pass: normalizations match (integrals, x N-samples scalings),
   axis ranges cover the data, mass is conserved after any wrapping/cuts, ratio
   panels centered where physics says they should be, direction-of-effect claims
   checked numerically.
3. Figures destined for a document: recompile it and view the actual page; commit
   plot + script + recompiled document together.
