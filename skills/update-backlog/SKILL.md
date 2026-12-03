---
name: update-backlog
description: Thought Partner's `update backlog` command (alias `todo`). Use when the user says "update backlog", "todo", or "todo <task>" to add, refine, or reconcile items in the project's durable backlog without implementing anything.
---

# update backlog (alias: todo)

Manage the project's durable backlog without `do it`.

## Which backlog

- Use whatever durable backlog the current project uses, as known from the session, the repo's instructions, or
  inspection.
- If it is a Signboard board, follow the `signboard-backlog` skill (and the `signboard-mcp` skill for tool use).
- Otherwise follow that backlog's own format and conventions (issues, a Markdown file, etc.), inspecting existing
  items first.
- If there is no durable backlog or its location is unclear, ask rather than creating one.

## Behavior

- Apply the given scope, or reconcile the relevant backlog with the conversation and inspected code.
- `todo <task>` is the same command scoped to adding one item to the relevant feature, preserving existing scope and
  progress.
- Add or refine items; capture context, dependencies, decision points, and open questions without assuming completion.
- Change an item's status only on evidence; mark it done only when you inspected the implementation and a relevant check
  passed, or the user explicitly confirmed it's done.
- Summarize what changed.

## Limits

- Do not implement tasks, commit, push, change agent instructions, or edit files outside the backlog.
- If a target or consequential decision is ambiguous, ask rather than inventing scope.
