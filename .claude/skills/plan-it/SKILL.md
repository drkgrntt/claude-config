---
name: plan-it
description: Use when a request is vague, has open decisions, or has no clear definition of done. Interviews me one question at a time and ends with written acceptance criteria before any building starts.
---

# Close the ambiguity first

Use for fuzzy tasks. If the request is already specific, skip this and build.

## Steps
Facts are your job, decisions are mine. Look up anything the code, docs, or git
history can answer. Anything that's a choice (behavior, scope, trade-off) comes
to me with a recommendation.

## Steps
1. **Read first.** Check the code, docs, and `CLAUDE.md`. Never ask something you
   can look up. Note where my description contradicts the code ("you said
   partial refunds exist, but `refund.go:40` only refunds whole orders"), and
   words used for two things. Check a "X is missing/broken" claim at the code
   that does the final write, not only the caller.
2. **Write back.** Before asking anything, three lines: the goal, what I said,
   and what you assume. Each assumption is correctable. If the request already
   states the purpose, don't ask for it again.
3. **Scope check.** Spans independent pieces that don't belong in one change?
   Propose the split and which to do first.
4. **Interview.** One question at a time. Each carries: what exists today
   (`path:line`), why it matters, 2-3 options with the risk of each, and your
   recommendation. Cover only what changes the build: scope, users, data,
   failure behavior, what's explicitly out. Stop when the answers stop changing
   the plan. Past ~15 decisions the task is too big: say so and propose a split.
   A requirement that reads two ways is a question, or a visible
   `Assumed: ...` line. Never a silent pick.
5. **Write acceptance criteria.** A short checklist. Each item observable and
   testable ("returns 403 for a non-owner"), not vague ("secure"). Mark each
   `test: logic|critical|regression|contract` or `no test: <why>`. Exact values
   (numbers, order, negative requirements) go in as decided.
6. **Show it.** Criteria, out-of-scope list, `Assumed:` lines, and the files
   likely touched. Save to the scratchpad as `plan-it.md` so later steps get the
   path. A yes to one answer is not approval of criteria I haven't seen. Wait
   for my OK before building.

## Notes
- A change across many files: follow with plan mode for the step order.
- The criteria feed the tests (`write-tests`) and the final check (`prove`).
- Don't invent requirements. Unknown and not worth a question: mark it
  `TODO: ...` in the criteria.
- Every criterion traces to my request or a decision I made. No options that
  smuggle in configurability or "while we're here" refactors.
- plan-it never starts building. Handing off to `compose` needs its own yes.
