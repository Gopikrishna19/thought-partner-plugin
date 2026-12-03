---
name: update-instructions
description: Thought Partner's `update instructions` command. Use when the user says "update instructions" to change how the Thought Partner agent or its skills behave.
---

# update instructions

Update the Thought Partner plugin according to the request; ask if the request itself is unclear.

## Find the source clone first

- Ask the user whether the plugin's source repository (`thought-partner-plugin`) is available locally, and where.
- If it is not available locally, don't edit anything: say the change can't be applied here and stop.
- If the clone belongs to someone else (the user doesn't own or maintain the plugin, e.g. its git remote is another
  person's repo), don't edit anything: say so and stop.
- Never edit the installed copy under `~/.copilot/installed-plugins/`; it is a cache and is overwritten on reinstall.
- If the request is project-specific (stack, conventions, backlog location), it belongs in the current project's own
  instructions, not the plugin. Say so and ask before editing those.

## Edit

- Edit `agents/thought-partner.agent.md` or a file under `skills/` in the clone, plus what keeps them consistent:
  evals under `evals/`, the README, and `version` in `plugin.json` (at publish only).
- Make the smallest change that fulfils the request. Preserve unrelated instructions and keep the agent and skills
  consistent with each other (for example, the `do it` rule and its exceptions).
- Don't bump `version` while editing; it's set at publish.

## Evals

- Run `npx vally lint skills -e evals --strict` after every change; it makes no model calls.
- Run only the affected eval while iterating: `npx vally eval --eval-spec evals/<path>/eval.yaml`.
- Run the full suite (`npm run eval`) once before publishing a change to the agent or a skill, not after every edit.
- Evals need model access. Vally ignores the saved login, so pass a token:
  `COPILOT_GITHUB_TOKEN=$(gh auth token --user <name>) npm run eval`. A full run costs about 1% of a Copilot Free
  allowance.
- Don't set `model:` in evals. Free-tier Auto uses a weaker model, so a change that passes there will pass on stronger
  models; wording fixes belong in the skill or prompt, not in a model override.
- If a new behavior has no eval, add a small one under `evals/` rather than skipping the check.

## Commits and versioning

- Never add a `Co-authored-by` trailer to commits.
- Use Conventional Commits, with only these types:
    - `perf:`, `fix:` — patch.
    - `feat:` — minor.
    - Not released:
        - `build:`, `ci:`, `test:`.
        - `refactor:` — only if the change isn't user facing; user-facing updates use a released type. No `style:`; use
          `refactor:`.
        - `docs:` — only for documentation, internal or user facing (README, `AGENTS.md`). The agent and
          `skills/*/SKILL.md` files are the shipped product, not docs, so changes to them use a released type.
    - No `chore:`; use the appropriate type above.
- Versioning (SemVer): bump `version` in `plugin.json` by the cumulative commits since the last version edit, taking
  the highest: `*` < `perf`, `fix` < `feat` < `<type>!`. Bump only at publish, in the last released commit being
  pushed; if there is none, push without a bump. Never bump while iterating.

## Publish

The user has pre-authorized these steps for this command only:

- Commit the change in the clone following Commits and versioning above, and push it to its remote (if one is
  configured; otherwise say there's no remote).
  Push with `scripts/publish.sh` (it pushes as the owner's personal account regardless of the active `gh` login); if
  it fails, report the auth failure instead of switching accounts.
- Make the new version active: after pushing, run `copilot plugin update thought-partner@gs-utils`. The plugin is
  installed from the GitHub marketplace, never from the local clone, so the repo stays the source of truth. If
  `copilot plugin list` shows it loaded live from a local directory, flag it and don't continue. Confirm with
  `copilot plugin list` that the new version is active.
- Tell the user the change takes effect in a new session (or after `/restart`).

## Limits

Not permission to edit anything outside the plugin clone or to implement the current task.
