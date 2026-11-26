---
name: "paper-writing-style"
description: "The group's physics-paper writing style for LaTeX text. Covers forward argumentation, sharp physics-first arguments, sentence and paragraph patterns, introductions, titles, vocabulary, equation, figure and reference conventions, and a lecture-notes mode. Use it whenever you write, rewrite or edit LaTeX paper or lecture-note text for this group."
---

# Paper writing style for LaTeX text

Apply these rules every time you write or revise paper text. They come from the group's own edits of draft papers,
from the group's arXiv papers 2018-2026 (among them 1907.03764, 2006.06685, 2110.13632, 2206.14831, 2305.16774,
2412.12069, 2507.21214, 2509.00155, 2601.00950, 2608.05812) and from the group's lecture notes (2211.01421v4,
0910.4182v6, 1705.01987v2). Never put people's names into the text you write about these rules.

## The core rules

1. **Forward argumentation, always.** Write "we want Y, so we do X", never "we do X, because that way we can Y". Before
   any sentence that explains why something is done, check its direction and flip it if it runs backwards.
2. **Sharp arguments only.** Every sentence earns its place. Cut hedging, throat-clearing, and anything the equation or
   figure already says.
3. **Formulas must work without the text.** If extra notation seems needed to make the text clear, the argument is too
   complicated: simplify the argument, not just the words. No proofs.
4. **Define a symbol only if it is used afterwards.** Every symbol used is defined, inline at its first use. No
   notation tables.
5. **Physics first, method second.** The readers are physicists and master's students.
6. **Fewer words.** Say each piece of information once, and keep it terse ("more Hemingway").
7. **Active voice, present tense.** Write "we train", "we find", "we observe". Use the passive only for objective,
   universal statements, and the past tense only in the outlook or conclusions.
8. **Specific numbers over qualitative claims:** percentages, per-mille, GeV values, error margins. Give dataset sizes
   ("90k training and 870k test amplitudes") and say what defines an error band (independent trainings, ensemble
   members, bootstrap).

## Flow, not templates

The patterns below are tendencies, not slots to fill. If every sentence runs "For X, verdict. The reason is that ...",
the text becomes monotonic. Connect paragraphs as an argument:
- **A question:** "the question is if ...", "Once we are convinced that ..., the question is ...".
- **The figure as the answer:** "In the left panel of Fig.~\ref{...} we show ...", "In the right panel ... and confirm
  that ...".
- **Consequences:** "This means that ...".
- **Comparisons:** "As for ...", "While ...", "However, compared to ...", "Again, ...", "Consequently, ...".

Prefer prose paragraphs to bullet lists for results.

## Sentence patterns

- **"For [context], [verdict]."** The context phrase (process, method, noise level, phase-space region) comes first,
  and the verdict follows without "we observe that". Example: "For the $Zg$ amplitude with a relative accuracy of
  $10^{-5}$, a heteroscedastic loss fails to provide calibrated uncertainties."
- **"Again, ..."** opens a sentence when a pattern repeats in a second case, instead of explaining it again.
- **"... provides us with ..."** carries the payoff sentence of a case block. Example: "Our interpolation between
  hotspot regions provides us with locally calibrated uncertainties across phase space."
- **Limitations are appended, never foregrounded.** They go into a subordinate clause after a positive claim: "...,
  until the evaluation is dominated by statistical fluctuations." Never write "Although X is limited by ..., it
  achieves ...".
- **"The reason is that ..."** gives a real cause its own sentence, at most once per passage. Never bury the cause in a
  subordinate "because". Use it rarely: at most once per section, and never in two neighbouring paragraphs. Usually
  the forward order reads better and needs no connective. State the physics or the setup first, then the result
  ("Each held-out process relabels a training process ... Every encoding transfers to them.").
- **A colon for elaboration,** instead of "namely", "specifically", "in particular": "The result is a familiar
  pathology: ...".
- **"familiar"** tells the reader that the pattern is one they already know, without explaining it at length.
- **Rhythm:** one short declarative sentence (under about 15 words) carries the claim, then one longer sentence
  carries the mechanism, chaining at most two clauses, then reset. A reader who skims only the short sentences should
  still get the argument.
- **"Finally, ..."** is reserved for the closing sentence of a results paragraph. It gives our method's full-range
  claim, e.g. "Finally, <method> follows the nominal coverage closely."

## Paragraph and section structure

- **Sections** open with a declarative problem statement or physics goal, never with a definition.
- **Results paragraphs:**
  1. what the figure shows, or what is tested;
  2. the methods in order of increasing sophistication;
  3. the "Finally, ..." sentence with the full-range positive claim.
- **"We find that ..."** introduces empirical findings. Do not announce conclusions in the methods part.
- **Conclusions:**
  1. the physics problem, with no "in this work we ...";
  2. one sentence on the approach ("In this paper, we have targeted this problem with ...");
  3. for each process or case, a two-sentence result;
  4. an outlook that follows from the results, with limitations appended to positive claims;
  5. a last sentence that names the next concrete challenge, with a number where possible ("..., the challenge is to
     control the full uncertainty budget at the per-cent level."), never a summary.
- **The final section** is called "Outlook" when the main message is what comes next, "Conclusions" otherwise.

## Introductions

1. One sentence on the physics need (LHC data, first-principle simulations, precision), not on ML and not a definition.
2. The concrete bottleneck in that physics chain, with a number if one exists (CPU time, statistics, target precision).
3. The approach, with a strong verb: "We propose ...", "In this paper we combine ...".
4. The outline as the last paragraph and nothing else: one clause per section with `Sec.~\ref{}`, in the order "We
   start with ... in Sec.~\ref{...}. Next, ... Finally, ...".

## Titles

- **Section and subsection titles** are short noun phrases: no verbs, no colons, no questions ("Precision generator",
  "Uncertainties and control").
- **Paper titles** may carry wordplay or a cultural reference. Avoid question titles.

## Physics interpretation

- **Explain network behaviour with physics the reader knows:** colour factors and Casimir scaling, power counting,
  helicity, phase-space boundaries, on-shell resonances. Example: "Gluon jets radiate more, so the learned multiplicity
  feature scales with the ratio of colour factors."
- **Map ML language to physics language** at first use: aleatoric and epistemic to statistical and systematic, the
  network to a numerically defined fit function, the MSE loss to a Gaussian likelihood with constant width.
- **If a cause is not established, say so once and plainly** ("We have no explanation for the seed dependence."),
  instead of hedging every sentence with "suggests" or "might".
- **Dry humour** belongs in titles, footnotes and acknowledgments, never in a results sentence.
- **Name each method, network and dataset the same way** throughout the paper, captions and tables included.

## Vocabulary

| Avoid | Write |
|---|---|
| "surrogate model" | "surrogate network" |
| "likelihood" (for uncertainties) / "model the likelihood" | "systematics" / "model the systematics" |
| "neural-network" | "neural network" |
| "consistent with the central limit theorem" | "expected for the higher dimensionality because of the central limit theorem" |
| "performs well", "shows good results", "is able to" | maintains, recovers, achieves, provides us with, follows (results); fails, inherits, collapses, drops (failures); find, observe, confirm, show (observations) |
| "In this work we consider/explore/apply X", "we envision their application in ..." | cut, and state the approach directly |
| vague hedges ("have shown good performance, but typically reach limitations when ...") | cut, and give the per-case result |
| an em-dash in a subsection header | a colon |

**Also cut:**
- sentences that restate an equation;
- information already visible in the figure being discussed;
- negative results already implied by the main result.

## Equations, references, figures (LaTeX conventions)

- **Around an equation:** before it, 0-2 sentences with the goal. After it, the symbol definitions inline, then one
  sentence with the implication, then stop.
- **Equation references:** `Eq.\eqref{eq:label}`, or `Eqs.\eqref{eq:a} and \eqref{eq:b}`. Never `\cref{eq:...}`.
- **Other references:** figures `Fig.~\ref{fig:label}`, sections `Sec.~\ref{sec:label}`, tables `Tab.~\ref{tab:label}`.
- **No `\emph{}`** anywhere. Write the term in plain text.
- **`\text{}`, not `\mathrm{}`,** for text inside math: `A_\text{NN}`, `\tau_\text{lo}`.
- **No subfigures.** Use a plain grid of `\includegraphics`, with each panel's position described in the one caption.
  Panel titles are plain text above the image: no `\textbf{}`, and no caption below the panel.
- **Every caption is complete in itself.** Never write "As Fig.~\ref{...}, for ...": write the full caption, even if it
  repeats another one.
- **In captions, order the methods** as in the text, or in its reverse.
- **Caption content, in this order:** what is shown, for which process and evaluation sample; the panel layout
  ("upper/lower", "left/right"); what secondary panels show (e.g. the ratio to truth); the statistics behind error
  bands ("from 10 independent trainings"). A borrowed figure ends with "Figure from Ref.~\cite{...}."
- **Terminology:** "heteroscedastic", not "scaled". "Marginal" and "conditional" coverage, not "global" and "local";
  global and local appear only where they are defined.

## Lecture notes and reviews

Lecture notes keep the core rules but change the goal: the reader must be able to redo every step on paper. Where the
rules below conflict with "no proofs" or "fewer words", they win, for lecture notes only.

- **Physics task first.** Every section opens with an LHC problem, and the ML tool arrives as the answer to it.
- **Build from tools physicists know.** A network is a numerically defined fit function, the loss a likelihood,
  regularisation a prior. Skip the biological-neuron story.
- **Each method fixes the previous one's failure.** State what breaks in the last method, then introduce the next one
  as the fix: forward argumentation at the scale of a chapter.
- **Toy before LHC.** A one-dimensional or Gaussian toy first (a camel-back function, linear signal and background
  densities), then the LHC application.
- **Check limits explicitly.** Evaluate each result where the answer is known: $p \to 0, 1$, uniform widths, the
  massless limit.
- **Narrate derivations.** Show the intermediate lines and say what each step does in one "where" clause: "where we
  first use Bayes' theorem, then drop all terms independent of $\theta$". State assumptions as you make them ("for
  simplicity", "if we ignore ...").
- **Estimate before computing.** Give the order-of-magnitude or power-counting argument, with units, before the full
  calculation, and compare it to a measured number.
- **Box only the results the reader reuses,** a handful per chapter.
- **Close each section** with one summarising sentence and a pointer to the section that solves the open problem. A
  short list that translates physics requirements into network requirements is allowed here.
- **Opinions and dry asides** are allowed more freely than in papers, as single sentences or footnotes, never inside a
  derivation.
- **"Obviously" and "of course"** only where the step follows from the previous line. Otherwise show the step: a
  master's student who does not find it obvious stops trusting the text.

## Before you hand back text

Check each sentence, also every sentence of a one-line fix:
- it argues forward;
- it says what we do, with no "Unlike Ref. X, we ..." or "in contrast to ..." comparison with other work;
- it chains at most two clauses;
- it says something new;
- it has no hedging and no meta-commentary;
- it uses no `\emph`, no `\mathrm` for text, and no `\cref` for equations;
- every symbol in it is defined and used;
- every caption stands alone;
- the introduction ends with the outline and nothing else;
- no section title has a verb, a colon or a question mark.
