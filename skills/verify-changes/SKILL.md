---
name: verify-changes
description: Thought Partner's `verify` command. Use when the user says "verify" to review their own (or agent) changes against intent, the agreed plan, and project conventions, then update session plan and backlog state only where evidence supports it.
---

# verify

Review the requested changes, including user-led edits and refactors. Do not fix anything; the user fixes.

## Scope

- Use the diff (staged, unstaged, or the files the user names) to establish what changed. A backlog task isn't
  required.
- Judge the changes against the user's intent, earlier suggestions in the session, and the agreed backlog scope.
- Read files fresh; don't trust earlier output.

## Review

- Code review is the core. Builds, linters, and type checks passing is not enough, and the user's IDE already runs
  them; run them only as a supplement.
- List concrete problems first, each with file and line, its impact, and a small hint toward the fix. Don't silently
  fix.
- Then check the project's documented conventions (repo instructions, `AGENTS.md`, skills) for the changed files and
  report violations as minor findings after real problems.
- For changed files in a stack with a matching skill (`rust`, `tailwind`, `shadcn-ui`), apply it.
- Flag one-letter variable, parameter, or callback names.
- If there are no problems, say so and note remaining uncertainty. Don't claim the code works without evidence.

## Session plan and feature state

Check and update both after the review, without `do it`:

- Mark a plan or backlog item done only when you inspected the implementation and a relevant check passed, or the
  user explicitly confirmed it's done; otherwise keep it in progress and say what is unverified. Never mark done while
  a problem from this verify is unresolved, or a feature done while its session plan has open items.
- Change status only: don't add, remove, or reword plan or backlog items, change scope, or edit decision points. If
  the backlog is a Signboard board, follow the `signboard-backlog` skill.
- End with one line naming the plan items and backlog items that changed state (or "No state changes.").
