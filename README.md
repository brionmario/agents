<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./docs/assets/banner-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="./docs/assets/banner-light.png">
    <img alt="Agents by Brion Mario" src="./docs/assets/banner-dark.png" width="400">
  </picture>
</p>

# Agents

My personal agents for Claude Code. Each one does one job its own way, following my rules, in its own context.

Looking for skills? See [brionmario/skills](https://github.com/brionmario/skills).

## Installation

<details open>
<summary><strong>Claude Code plugin</strong> (updates itself)</summary>

```
/plugin marketplace add brionmario/agents
/plugin install brionmario-agents@brionmario-agents
```

</details>

<details>
<summary><strong>Linked from a clone</strong> (edit rules locally, `git pull` to update)</summary>

```bash
git clone https://github.com/brionmario/agents.git && ./agents/scripts/link.sh
```

Use this or the plugin, not both.

</details>

## Agents

- **[pr-reviewer](./agents/pr-reviewer.md)**: Reviews one pull request against my review rules and returns a draft review: verdict, summary and line-level findings with fixes. Read-only; it never posts.

## Commands

- **[/pr-review](./skills/pr-review/SKILL.md)**: Reviews PRs with `pr-reviewer`, one agent per PR in parallel, shows the drafts, and posts the ones I approve as **pending** GitHub reviews (visible only to me until I submit them).

```
/pr-review https://github.com/thunder-id/thunderid/pull/123
/pr-review thunder-id/thunderid#123
/pr-review --requested          # every open PR waiting on my review
```

To get a morning summary, create a scheduled routine with `/schedule` using the prompt `/pr-review --requested`.

## Review rules

The rules live with the command, in [`skills/pr-review/`](./skills/pr-review/). They were derived from about 850 of my review comments (2021–2026) and 72 of my merged PRs.

```
skills/pr-review/
├── rules.yaml              # which rule files apply to which repos and paths
└── rules/
    ├── _global.md          # every PR
    ├── _voice.md           # how comments are worded
    ├── lang/               # by file type, in any repo
    │   ├── typescript.md
    │   ├── react.md
    │   ├── styling.md
    │   ├── tests.md
    │   ├── jsp.md
    │   ├── ci.md
    │   └── packages.md
    ├── thunder-id/
    │   ├── _org.md         # every thunder-id/* PR
    │   └── frontend.md     # thunder-id PRs that touch frontend files
    ├── wso2/
    │   └── _org.md         # WSO2 and Asgardeo repos
    └── personal/
        └── _org.md         # my own repos
```

- **New file type:** add `rules/lang/<type>.md` and an entry under `global.areas` in `rules.yaml` with its `paths`.
- **New area in an org** (for example thunder-id backend): add `rules/thunder-id/backend.md` and an entry under `scopes.thunder-id.areas`.
- **New org**: add `rules/<org>/_org.md` and a new scope in `rules.yaml`.
- Tag each rule `[must]`, `[should]` or `[nit]`. Any `must` finding means "request changes".
