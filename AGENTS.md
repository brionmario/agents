# Maintaining this repo

- Agents live in `agents/<name>.md`. Commands and other skills live in `skills/<name>/SKILL.md`.
- Every agent and command has a line in `README.md`, with its name linked to its file.
- An agent that is started by a command takes everything it needs from the command's prompt (for example `RULES_DIR` for `pr-reviewer`), so it works the same whether installed as a plugin or linked with `scripts/link.sh`. Never hard-code an install path.
- Agents only read. Anything that posts, comments, pushes or otherwise acts outside the machine happens in the command, after the user approves it in chat.
- Commands that dispatch agents start each one with a fresh context.
- When you change `rules.yaml` or add a rule file, keep the tree in `README.md` in sync.

## Releasing

Bump `version` in `.claude-plugin/plugin.json` and `metadata.version` in `.claude-plugin/marketplace.json` together. Run `claude plugin validate .` after touching either manifest.
