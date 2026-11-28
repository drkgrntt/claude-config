---
name: deps
description: Use when I ask to check, audit, or update dependencies, or about known vulnerabilities in a project's packages. Reports first, then updates in small verified batches.
---

# Dependency checkup

## Report first, change nothing
1. Use the repo's own package manager. Common checks:
   - Node: `npm audit` and `npm outdated` (or the pnpm or yarn equivalents).
   - Go: `go list -m -u all`, and `govulncheck ./...` if it's installed. Don't
     install tools without asking.
2. Table: package, current, target, why (vulnerability, major, minor), risk.
3. For each vulnerability, say whether the code actually reaches it, or
   "couldn't tell".
4. Recommend what to update now and what to leave. Wait for my OK.

## Updating
- Security fixes first. Patch and minor together, each major on its own.
- Read the changelog for breaking changes before a major.
- Never use `npm audit fix --force`.
- Run build and tests after each batch. Report anything that broke.
- No commit, push, or deploy unless I ask.
