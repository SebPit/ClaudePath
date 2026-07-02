---
name: usage-review
description: Audit the user's recent prompts and Claude usage habits, and report concrete improvements. Run this regularly (e.g. weekly or every ~10 sessions).
disable-model-invocation: true
argument-hint: "[number of recent sessions to review, default 10]"
---

# /usage-review - coach pass over recent prompts

Dispatch the `usage-coach` agent with this instruction: review the
${ARGUMENTS:-10} most recent session transcripts of THIS project (see the
agent's own instructions for where transcripts live and how to extract user
prompts), evaluate against Anthropic's best-practice list, and return the
structured report (overall read, top 3 improvements with quoted evidence,
what works well, suggested rules/skills).

Then present the report to the user verbatim-ish (tighten, do not soften), and
offer to implement any suggested rules/skills immediately. If a suggestion
implies a CLAUDE.md or skill change, that edit goes through the normal
checkpoint flow.

Privacy note: transcripts stay local; the report must not quote secrets or
personal data.
