---
name: incident
description: Use when production or a live service is broken, down, or losing data right now. Orders the work as confirm, contain, then fix, with every production action gated on my OK.
---

# Something is broken in production

Stop the damage first. Understand it fully later.

## Rules
- Look freely at logs and status. Ask before every action that changes
  production, including rollbacks and restarts.
- Never print `.env` values or paste user data into chat or tickets.

## Steps
1. **Confirm.** What is broken, for whom, since when. Show the evidence.
2. **What changed.** Recent deploys, migrations, config, dependencies, and
   outside services.
3. **Contain.** Recommend the smallest reversible step: roll back, disable the
   feature, or pause the job. Say what it won't undo, such as a migration or
   bad data already written.
4. **Verify.** Check logs and the live URL after the step.
5. **Fix.** Find the cause with `triangulate`, add a failing test, then fix.
   Deploying it needs my OK.
6. **Wrap up.** In chat: timeline, cause, fix, what's still affected, and one
   change that would have caught it. Don't write a doc unless I ask.
