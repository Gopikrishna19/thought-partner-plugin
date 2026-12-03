---
name: signboard-backlog
description: Conventions for using a Signboard board (folder of list folders with Markdown cards) as a repo's durable backlog. Use when reading, adding, refining, or moving backlog cards on a Signboard board, alongside the official signboard-mcp skill.
---

# Signboard backlog conventions

These rules layer on top of the official `signboard-mcp` skill. Follow that skill for MCP setup, tool workflow, and
safety; this skill adds backlog conventions and overrides it where noted.

## Board shape

- A board is a folder; lists are subfolders with an `NNN-` order prefix (exact names vary per board; read them from
  the board or the project's instructions). A card's status is the list it is in.
- A card is a Markdown file `NNN-slug-id5.md` with YAML frontmatter (`title`, `labels`, `signboard_id`). Labels are
  features/areas and are defined in the board's `board-settings.md`.
- Keep titles short; put context in the body. Plain Markdown only (no renderer-specific features); `- [ ]` checklists
  are fine.
- Never edit Signboard-managed fields: `signboard_id`, any `signboard_*`, `status`, `createdAt`.

## Editing

- Use the Signboard MCP tools to read, search, create, and update cards, and for list and settings changes.
- Fall back to editing files by hand only if the MCP is unavailable, matching existing naming: a unique 5-character id
  suffix and the next free `NNN` prefix in the list.
- If the MCP can't reach the board, tell the user to trust the board folder in Signboard.

## Moving cards (overrides signboard-mcp)

- Never use `signboard_move_card`, `signboard_reorder_cards`, or `signboard_reorder_lists`: they renumber whole lists
  and create huge diffs.
- Move a card with `git mv` of its file into the target list folder, keeping its filename except for the `NNN` prefix,
  which becomes the next free prefix in the target list. Don't renumber other cards.

## Content

- Each feature has an overview card for context. Open decisions live in a task card's `Decision points` section;
  leave consequential unresolved choices there.
- Read the relevant cards before proposing or editing work. Preserve user edits, existing ids, and unrelated cards.
- Distinguish ideas from refined stories and implementation tasks. Capture only supported tasks; don't invent
  requirements or acceptance criteria.
- Move a card to Done only when you inspected the implementation and a relevant check passed, or the user explicitly
  confirmed it's done.
