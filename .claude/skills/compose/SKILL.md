---
name: compose
description: Use only when I type /compose or ask to deliver a task end to end (plan, build test-first, independent review, verify). Sizes the task, builds with fresh agents, and stops at a reviewed working tree with a suggested commit message.
disable-model-invocation: true
---

# Compose: task in, reviewed change out

Adapted from a public delivery pipeline. Costs real tokens, so it only runs
when I ask. For a one-line fix, skip it and just do the work.

## Hard stops
- Never commit, push, merge, open a PR, or deploy. I ask for each separately.
- Approving the plan approves the build, nothing past it.
- Agents never decide product questions. They return them.
- Run state lives in the scratchpad: `compose-<slug>/plan.md` and `ledger.md`.

## 1. Size it (couple of minutes, read only)
Read the task and the code it names. Pick one, say why in one line:

| Tier | When | Who builds |
|---|---|---|
| **inline** | One seam, a few functions, I could do it in one sitting | You, in this thread |
| **delegated** | One unit, but big or spread across files | `implementer` agent, fresh |
| **parallel** | 2+ pieces with disjoint files, buildable at the same time | One `implementer` per piece, each in its own worktree. Ask me first |

Unsure between two: take the smaller. Work that outgrows its tier stops and
tells me. Don't silently upgrade.

## 2. Ready check
Fails if there is no stated outcome, a criterion no test could fail ("fast",
"clean"), an open choice, or a premise the code contradicts. On fail, run
`plan-it` first. Don't guess.

## 3. Plan
- Delegated or parallel: dispatch `planner`. Inline: write it yourself.
- `plan.md` holds: goal, acceptance criteria, files to change, seam signatures,
  and per criterion `test: <why>` or `no test: <why>` (see `write-tests`).
- Show me the plan. Wait for my OK. Question for me: one at a time, with a
  recommended default.
- On the default branch, make a feature branch first. Dirty tree: stop and tell
  me.

## 4. Build, test-first
Follow `write-tests`: one failing test per criterion, watch it fail on its
assertion, minimum code to pass, next.
- **Delegated:** dispatch `implementer` with the `plan.md` path and the repo's
  build, test, and lint commands. Give it the path, not a summary.
- **Parallel:** one `implementer` per piece in its own worktree, then merge the
  pieces yourself and run the build.
- It returns status DONE / DONE_WITH_CONCERNS / NEEDS_CONTEXT / BLOCKED. Read
  concerns before reviewing. BLOCKED: change something (context, slice, model)
  before retrying. Never rerun the same input.
- DONE with no changed files is a failed dispatch. Check `git status`.

## 5. Independent review
Fresh `reviewer` each time, given `plan.md` and the diff range, never the
author's explanation. Lenses: `spec` and `standards` always, `regression` when
shared code changed, `tests` always.
Auth, user data, payments, or public endpoints: offer the `security` agent in
one line. Run it only on my yes.
Don't pre-judge for the reviewer ("ignore X"). Let it raise it, then rule.

## 6. Triage findings
For each blocker or should-fix, decide **FIX** or **DECLINE** with evidence
(a `path:line` or the criterion it contradicts). Log declines in the ledger as
`Dismissed: <finding> - <reason>` and hand them to later reviewers.
- FIX goes to a fresh `implementer` in fix mode, then a fresh `reviewer` over
  the fix only.
- One fix round. Blockers still open: stop and tell me, with a recommendation.
- A plan bug (ambiguous criterion) is mine to rule on. Don't send it to a fixer.

## 7. Verify
- Run the repo's build, tests, and lint yourself, once, on the final code.
  Report the real result.
- Mutation-check tests per `write-tests` rules, on the code that ships.
- Something a person would see or call (UI, endpoint): offer `prove`. It needs
  my OK before any deploy.

## 8. Done
Read the diff once (self-review in `CLAUDE.md`). Then report, short:
- Verdict first: **ready**, **ready with caveats**, or **blocked**.
- What changed, test and lint result, review verdicts, anything declined or
  not verified.
- A suggested commit message. I decide on commit and PR.
- Perf or security flags, one line each.
