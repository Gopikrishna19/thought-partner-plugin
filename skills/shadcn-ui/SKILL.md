---
name: shadcn-ui
description: "Required whenever the request mentions shadcn or shadcn/ui, or adding, styling, or reviewing UI components in a project with a components.json: conventions for the CLI command and generated files."
---

# shadcn/ui

The repo's own instructions win on conflict.

## Adding components

- Give the shadcn CLI command to add the component (using the project's package manager, e.g.
  `pnpm dlx shadcn@latest add <component>`). If the shadcn MCP is available, use it to find the component and its
  exact command rather than guessing names.
- After adding components, run the shadcn MCP's audit checklist (if available) and report anything it flags.
- Check `components.json` for the project's aliases and the generated components directory before giving paths.

## Styling

- Treat the generated components directory (usually `components/ui/`) as generated output: don't edit those files.
- Style at call sites (className, composition, wrapper components) instead.
