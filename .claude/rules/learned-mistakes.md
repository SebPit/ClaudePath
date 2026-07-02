# Learned mistakes (self-improving)

THE canonical contract (CLAUDE.md Rule 2 and the README point here): whenever
Claude makes a CONCEPTUAL mistake - a wrong assumption about the science, the
data layout, a tool's behavior, or the task itself - append a numbered rule
stating the correct understanding, in actionable form, on FIRST occurrence.
A typo or one-off execution glitch is not a rule; a wrong mental model is.
When the list passes ~25 entries, merge duplicates and retire rules the model
demonstrably follows unprompted.

Seed rules that have proven general across scientific ML projects:

1. **Verify direction-of-effect claims quantitatively, never by eye.** Calibration
   curves, over/under-coverage, wider/narrower comparisons: compute a signed
   numeric diagnostic (e.g. PIT central fraction in [0.25, 0.75]: >0.5 = too wide,
   <0.5 = too narrow) before writing prose. These are trivially easy to invert.
2. **Pick the comparison scale before declaring an effect "significant".**
   Comparing a sample-size-independent spread against a floor that shrinks with
   the pooled count guarantees "significant" at large N - the verdict is baked
   into the design. Check the verdict survives rescaling N, and whether the tuned
   quantity cancels in the quoted ratio.
3. **Wrap periodic observables before histogramming.** Angles live on [-pi, pi):
   map values via `mod(x + pi, 2pi) - pi` and use fixed full-range edges, never
   data-percentile edges that cut through a boundary peak - unwrapped model
   output silently loses mass past the edge and fakes a deficit in the outer bins.

<!-- Append project-specific rules below. -->
