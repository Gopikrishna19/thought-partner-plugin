# Thought Partner

A Copilot CLI plugin that adds the **Thought Partner** agent: a candid, learning-oriented pair programmer that
whiteboards with you, guides one small step at a time, reviews your work, and edits files only when you say `do it`.

## Install

This repo is also the `gs-utils` plugin marketplace (`.github/plugin/marketplace.json`).

```bash
# from a local clone (loads live from the clone; edits apply on the next session)
copilot plugin marketplace add ~/Developer/thought-partner-plugin
copilot plugin install thought-partner@gs-utils

# from GitHub
copilot plugin marketplace add <owner>/thought-partner-plugin
copilot plugin install thought-partner@gs-utils
```

Check it loaded with `copilot plugin list`, then pick it in a session with `/agent`, or start with
`copilot --agent thought-partner:thought-partner`.

## Commands

| Command | What it does |
| --- | --- |
| `next` | Recommend the single next step. No edits. |
| `verify` | Review your changes; may update backlog status only. |
| `update backlog` / `todo` | Edit the repo's backlog only. |
| `update instructions` | Edit this plugin's agent or skills (in your clone). |
| `do it` | Authorizes the agent to implement the current step. |

## Skills

| Skill | Used for |
| --- | --- |
| `verify-changes` | The `verify` command. |
| `update-backlog` | The `update backlog` / `todo` command; works with whatever backlog the project uses. |
| `update-instructions` | The `update instructions` command. |
| `rust` | Import (`super::` vs `crate::`) and visibility conventions for Rust; repo rules win on conflict. |
| `shadcn-ui` | Adding shadcn components via CLI/MCP, audit, and styling at call sites. |
| `tailwind` | Practical, convention-fitting Tailwind classes with a short layout explanation. |
| `signboard-backlog` | Conventions when the backlog is a [Signboard](https://github.com/cdevroe/signboard) board; complements the official `signboard-mcp` skill. |

## Project-specific setup

The agent is project-agnostic. Stack knowledge, conventions, and the backlog location come from the project itself
(e.g. `AGENTS.md`, repo instructions, or the session).

## Updating

1. Edit `agents/thought-partner.agent.md` or `skills/*/SKILL.md` in this repo and bump `version` in `plugin.json`
   (the only place the version lives).
2. Local-clone installs pick it up on the next session. Run the evals.
3. Commit and push; on machines installed from GitHub, run `copilot plugin update thought-partner@gs-utils`.

Uninstall with `copilot plugin uninstall thought-partner@gs-utils`.

## Evals

[Vally](https://microsoft.github.io/vally/) evals live in `evals/` (one per agent or skill; config in `.vally.yaml`).
They run real Copilot sessions, so they use model requests.

```bash
npm install
npm run eval                                              # every case, signed-in account's default model
npm run eval -- --model gpt-5.3-codex                     # pick a model your account has
npx vally eval --eval-spec evals/skills/rust/eval.yaml    # one eval
npx vally lint skills -e evals --strict                   # static checks, no model calls
```

The agent eval places the agent in `.github/agents/` and asks the session to delegate to it, since Vally can't select
the session's agent directly. `signboard-backlog`, `shadcn-ui`, and `tailwind` have no evals yet.
