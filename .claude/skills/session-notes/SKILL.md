---
name: session-notes
description: Use at the START of a session that continues previous work, and at the END of any session with substantial progress - maintains NOTES.md so state survives between sessions and machines.
---

# Session notes (NOTES.md)

The repo keeps a reverse-chronological running log, `NOTES.md` (or the project's
existing equivalent, e.g. `training_notes.md`) - the PORTABLE memory. Harness
memory is machine-local; anything a future session on another machine needs must
land here.

## At session start (continuing work)
Read the newest entry first: it states what was in flight, running jobs and how
to check them, and the next steps. Trust it over stale memory.

## At session end / after a substantial unit of work
Append (or update) a dated entry containing:
- **What changed**: files touched, results obtained (with the headline numbers).
- **In flight**: submitted jobs with ids, ETAs, and the exact retrieval/check
  commands; anything blocking.
- **Next steps**: concrete, in priority order - written so a fresh session (or
  another machine) can resume without this conversation.
- **Decisions + why**: anything a future reader would otherwise re-litigate.

## Rules
- New entries go on TOP (newest first); mark superseded entries DONE rather than
  deleting them.
- Record job submissions at submit time (ids + recipe), not after they finish.
- Never put credentials here; reference the untracked secrets file instead.
- Commit NOTES.md updates together with the work they describe (checkpoint skill).
