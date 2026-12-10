---
name: "failure-scenarios"
description: "Find how a plan, diff, or feature fails in ways happy-path review misses. Use on \"what could go wrong\", \"edge cases\", \"stress test this\", or before calling work done."
---
 
# Failure scenarios
 
Find the failures the author did not think of. Loud failures (exceptions, timeouts, error responses) are usually handled already. Hunt the quiet ones, where nothing raises and the result is still wrong.
 
## 1. Inventory and questions
 
Read the diff or plan. List every item of each kind with file:line, then ask its questions. Skip kinds that are absent.
 
| Kind | Ask |
|---|---|
| **Inputs** (params, payloads, API responses, files, config) | Missing, unknown, wrong type, malformed: rejected or silently accepted? Zero, negative, huge, null, empty, duplicate, wrong unit: what range is plausible, and where is it enforced? Is a success response with empty or partial content told apart from real data? |
| **Collections** (returned, loaded, iterated) | What happens at zero, one, and a million items? Is it bounded, paginated, indexed? Is the ordering defined? |
| **Writes** (create, update, delete, overwrite) | What triggers it, and can missing data trigger it? Is it safe to run twice? What state is left if it stops halfway? Can it be undone? |
| **Derived values** (aggregates, rankings, caches, anything shared) | Can one bad record skew it or break it for everyone? When does it go stale? |
| **Background and scheduled work** | What starts it, and what restarts it after a deploy or crash? First run on empty data. Overlapping runs. Retries, and work arriving out of order. |
| **Shared state** | Two actors at the same moment: lost update, double submit, a gap between check and act? |
| **Access** | Who can call this? Can one user or tenant reach another's data by changing an id? |
| **Dependencies** (services, libraries, clocks) | Slow, down, rate limited, or returning a changed shape. Time zones, DST, clock skew. |
| **The change itself** | Does it work against existing data and old clients? Migration on a large table. Can it be rolled back? |
 
Then, for the change as a whole: if this goes wrong in production, how does anyone find out?
 
If `.claude/failure-lenses.md` exists, apply its questions too.
 
## 2. Report
 
Lead with the worst. For each scenario:
 
- **Trigger**: the concrete input or event, with actual values (not "bad data")
- **Result**: what the user or the data looks like afterward
- **Reach**: one record, one user, or everyone
- **Fix and test**: the smallest change, and the test that would have caught it
 
Rules:
 
- Every scenario points at real code (file:line). No generic advice.
- Trace the code path before reporting. Drop anything already handled.
- At most 7 scenarios, ordered by reach and likelihood. End with one line naming the kinds that came up clean.
- Do not fix anything until asked.
- When the user reports a failure this skill missed, offer to add a one-line question for it to `.claude/failure-lenses.md`.
 
## Quiz mode
 
If invoked with `quiz`: show only the inventory, ask the user to name the failure scenarios themselves, then report what they caught, what they missed, and which kind each miss belongs to.
