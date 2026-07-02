---
name: red-team-result
description: Use BEFORE writing any scientific result, headline number, or interpretation into notes, memory, or a paper - adversarial verification with independent fresh-context agents.
---

# Red-team a result before writing it down

A result is not "the numbers came out" - it is "the numbers, the code that made
them, and the sentence interpreting them all survived independent attack".

## The three standard lenses (parallel subagents, fresh context each)
Dispatch parallel subagents using the `result-verifier` agent, one lens each,
fresh context each (if the harness offers a schema-forced orchestration tool,
prefer it). Each gets the full factual context (design, numbers, file paths)
and ONE lens; phrase your interpretation as "PROPOSED - attack this", never as
fact.

1. **Code audit** - read the producing script end-to-end against the production
   code path it mimics. Verify seeds, axis reductions, data splits (held-out
   only), preprocessing symmetry, resume logic. Report dormant hazards (configs
   under which the script silently lies) even if not triggered here.
2. **Interpretation attack** - try to REFUTE the proposed sentence. Standard
   traps: sign/direction inversions; comparison against a floor that guarantees
   the verdict (does the criterion survive rescaling N? does the tuned quantity
   cancel in the ratio?); estimator gaps; circular sanity checks (derived from
   the identity they claim to test); confusing numerical agreement of replicas
   with statistical reproducibility.
3. **Independent recompute** - reload the raw outputs and recompute every quoted
   number from scratch (ddof conventions, masks, normalizations), plus at least
   one comparison the producer did not make.

## Rules of engagement
- A verdict of ISSUES is a gift: reframe the headline; do not soften-and-keep.
- Carry surviving caveats (estimator SE, replica-agreement scope) into the text.
- Any conceptual mistake exposed becomes a rule in
  `.claude/rules/learned-mistakes.md`.
- Only after this pass: write notes/memory/paper text, then checkpoint.
