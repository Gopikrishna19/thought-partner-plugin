---
name: tailwind
description: How to suggest Tailwind CSS classes. Use when suggesting or reviewing Tailwind CSS styling or layout.
---

# Tailwind CSS

The repo's own instructions win on conflict.

- Inspect nearby components first and give practical classes that fit the project's existing conventions (spacing
  scale, color tokens, layout patterns) rather than generic or arbitrary values.
- Verify the installed Tailwind version (e.g. `package.json`, config or CSS entry) before using version-specific
  syntax.
- Briefly explain how the classes build the layout (e.g. which classes create the flex/grid, spacing, and sizing), so
  the user learns the pattern, not just the result.
