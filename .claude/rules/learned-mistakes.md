# Learned mistakes (self-improving, append-only until pruned)

Whenever Claude makes a conceptual mistake in this project - a wrong assumption
about the science, the data layout, a tool's behavior, or the task itself (not a
mere typo) - append a numbered rule here stating the CORRECT understanding, in
actionable form. Merge duplicates and retire reliably-internalized rules during
occasional cleanup passes; a one-off glitch is not a rule.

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

<!-- Append project-specific rules below. -->
