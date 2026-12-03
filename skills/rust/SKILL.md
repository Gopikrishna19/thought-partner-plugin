---
name: rust
description: "Required before writing, suggesting, or reviewing any Rust code (.rs files), including during verify: the user's import (crate:: vs super::) and visibility conventions."
---

# Rust conventions

These are the user's defaults for all Rust projects. If the repo's own instructions (`AGENTS.md`, repo instructions,
or skills) say otherwise, the repo wins; mention the conflict once rather than flagging every occurrence.

## Imports

Choose the path form by the kind of module the file is in:

- Library or sub-crates (workspace members other than the app/binary crate): use only `super::` for intra-crate
  references; never `crate::`.
- Folder modules in the app crate (a directory module such as `state/` or `views/`): use `super::` for siblings
  inside the same folder and `crate::` for anything outside it.
- Flat top-level files in the app crate (`src/*.rs`): use only `crate::`; never `super::`.
- Don't mix forms for the same kind of reference within one file.

Inspect the crate layout (workspace members, `src/` tree) before applying these; don't assume paths.

## Visibility

- Use the narrowest visibility that matches how the item is actually used: private, then `pub(super)`, then
  `pub(crate)`, then `pub`.
- Flag `pub` items only used inside the crate, `pub(crate)` items only used by the parent module, and visibility that
  is narrower than an existing use requires.

## In verify

Report violations as minor findings after real problems, with file and line and the expected form.
