---
name: spike
description: Use only when I ask for a spike, a throwaway prototype, or to move fast and break things. Builds a rough experiment in an isolated branch to answer one question, skipping tests and polish.
---

# Spike: build to learn, then throw away

The output is an answer, not code to keep.

## Before building
- State the one question the spike answers, and what a yes or no looks like. Ask
  only if it's unclear.
- Work in a separate git worktree on a `spike/<slug>` branch. No git repo? Use a
  new scratch folder. Never spike in my working tree.

## While building
- Take the shortest path: hardcode, stub, copy, ignore edge cases.
- Skip tests, docs, self-review, and cleanup. This overrides the usual quality
  and test rules, for the spike only.
- A new dependency is fine inside the spike. List each one in the report.
- Stop once the question is answered.

## Still applies
- No production, real user data, or deploys.
- No secrets in code, and never print `.env` values.
- No commit, push, merge, or branch or worktree deletion unless I ask.

## Report
- The answer: yes, no, or still unknown, and the evidence.
- What was faked, and what would be hard to do properly.
- The full path of the worktree.

Spike code is never merged. If the idea goes ahead, rebuild it properly, with
`plan-it` and tests.
