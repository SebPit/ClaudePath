---
name: memory-prune
description: Use when MEMORY.md exceeds ~150 lines, when a "Current state" entry is more than a month old, or roughly monthly - grow-and-prune pass over memory, notes, CLAUDE.md, and rules so old context does not clog what loads every session.
---

# Memory prune: keep the always-loaded context current and lean

Only the first 200 lines / 25 KB of `MEMORY.md` load each session, and every
stale line in it costs attention. ~150 lines is the prune trigger; 200 lines /
25 KB is the load limit - the gap is headroom so growth never silently truncates
the index. Memory is grow-AND-prune: capture eagerly, retire deliberately.
Never delete without archiving.

## The pass
1. **Index (`MEMORY.md`)**: every line must earn its place TODAY. Completed or
   superseded "active work" sections move VERBATIM into a dated archive topic
   file (`active_work_archive_<period>.md`) and are replaced by a one-line
   pointer. Keep a short "Current state (<date>)" section on top of the topic
   list; anything older than the last real state change gets folded down.
2. **Topic files**: mark superseded content DONE/OBSOLETE at the top rather than
   rewriting history; merge near-duplicate topics; fix `[[links]]` broken by
   renames.
3. **Feedback/rule memories**: if a feedback memory has been codified as a
   CLAUDE.md / learned-mistakes rule AND the behavior is reliably followed,
   shrink the memory to a one-line pointer at the rule. The rule is the durable
   home; memory is the staging area.
4. **CLAUDE.md and rules**: review CLAUDE.md and the non-learned-mistakes files
   in `.claude/rules/` for outdated, conflicting, or reliably-followed-unprompted
   lines; delete them, demote procedures to skills, or path-scope them -
   per-line test: would removing this cause Claude to make mistakes?
5. **Session notes (`NOTES.md`)**: newest-first is the contract - verify the top
   entry describes the CURRENT state; mark finished entries DONE. Do not trim
   the notes file itself (it is on-demand, not always-loaded).
6. **Verify before finishing**: index under ~150 lines (headroom below the
   200-line / 25 KB auto-load limit), no secrets
   (`grep -ri "password\|token\|secret" .claude/memory/` - redactions only),
   every index link resolves, and nothing was deleted that is not in an archive
   file. Commit the prune via `checkpoint` with a message listing what was
   archived.

## What NOT to prune
- Anything describing in-flight work (running jobs, unmerged branches).
- User preferences/feedback that are not yet codified as rules.
- The archive files themselves (they are on-demand and cheap).
