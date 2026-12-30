---
name: delegate
description: Use before spawning a subagent, or when deciding whether to delegate work. Covers which agent type fits, how to write the spec, and what to keep direct.
---

# Delegating to subagents

Delegate deliberately, not by default. Each spawn re-derives context from its
prompt alone and costs real tokens. If one or two reads or edits would settle
it, do it directly.

## Pick the type by phase
| Phase | Agent |
|---|---|
| Find out where things live, or what pattern exists | **Explore** (read-only) |
| Find out what docs say (local `docs/` or external) | **scout** (custom, read-only) |
| Turn an open-ended problem into a concrete spec | **planner** (custom), or built-in **Plan** |
| Build something fully specified and self-contained, test-first | **implementer** (custom, haiku), in a worktree if parallel |
| Build something that needs open-ended judgment | **general-purpose** |
| Independent check of a finished diff | **reviewer** (custom, read-only) |
| Attack a plan before building it | **reviewer**, `skeptic` lens |
| Hunt for unhandled or untested cases | **reviewer**, `edges` lens |
| Deep security pass on auth, user data, payments, or public endpoints | **security** (custom, read-only) |

These are phases of one task, not competing options.

## Spec for a build agent
The agent remembers nothing, so write all of it:
- Goal.
- Exact files to touch, and files not to touch.
- Existing patterns to match.
- Constraints from the repo's CLAUDE.md.
- How to verify, and what not to do.

If the spec can't be written without back-and-forth, don't delegate it.

## Handoffs between stages
A spec or acceptance criteria that lives only in chat gets lost or retold.
- Before handing it to another agent, save it to a file in the scratchpad.
- Give `reviewer`, `security`, and build agents its full path, not a summary.
- Update the file when a decision changes.

## Briefs and reports
- Brief: a file path plus a few lines, not the plan retyped. Exact values
  (signatures, numbers, criteria) live only in the file.
- Ask for a short return: a status line, files changed, test result, concerns.
  Full detail goes in a report file only when it's long.
- Build agents report one of: DONE, DONE_WITH_CONCERNS, NEEDS_CONTEXT, BLOCKED.
  Read concerns before reviewing. BLOCKED means change something (context,
  slice, model). Never rerun the same input.
- A "done" with no changed files, or a pass with open findings, is a failed
  dispatch. Check `git status`.
- Don't pre-judge for a reviewer ("ignore X"). Let it raise, then rule.
- Several small edits of the same kind: one brief, one dispatch.
- The `compose` skill chains these for a whole task.

## After it returns
- Review the diff against the spec.
- Resolve overlaps between pieces.
- Run the build and tests yourself.

## Keep these direct
- Iterative debugging and "still broken, try this" loops.
- Git workflow.
- Small edits and doc changes.
- Anything touching secrets.
- Verification that mutates a live external system.

## Never delegate
Product decisions, commits, pushes, merges, or deploys.
