# Global rules

These apply to every PR, in any repo. They are derived from about 850 of Brion's review comments (2021–2026) and 72 of his own merged PRs.

Severity:
- `[must]`: blocks the merge ("request changes").
- `[should]`: worth fixing in this PR, or in a named follow-up PR.
- `[nit]`: only mention it when there is nothing more important. Never use the word "nit" in the comment itself (see `_voice.md`).

## Formatting follows the repo, not a personal style

- [should] The change matches the repo's own formatter and lint config (indentation, quotes, semicolons, brace spacing, trailing commas, line length up to about 120). Read `.prettierrc`, `.editorconfig` or the ESLint config before flagging anything. Don't impose one repo's style on another.
- [should] When formatting is off in many places, don't comment on each one. Leave one comment and say the editor's Prettier or ESLint setup isn't being applied.
- [nit] No stray or doubled blank lines, and no blank line just inside an opening brace. Every file ends with a newline.
- [nit] Where the repo's style uses them, put a blank line before `return`, `if`, `try` and `throw`, and after a block of variable declarations.
- [nit] A statement that fits on one line (about 120 characters) stays on one line. One that doesn't is broken one item per line.

## License headers

- [must] Every new source file has the repo's license header. This includes tests, scripts, styles, SVGs, YAML and workflow files. See the org rule file for the exact header.
- [should] The year is the year the file was created, and it stays that year when the file is moved or migrated with its history. The company or author name is the current one.

## Noise

- [must] No `console.log` or debug output left in library or app code. Use the repo's logger, show the error in the UI, or leave a `TODO` that links an issue.
- [should] No commented-out code.
- [should] No `TODO` or `FIXME` without a linked issue or PR, and no leftover temporary comments.
- [should] No unused variables, state, imports, props or files. This includes generated or boilerplate files nobody asked for, such as starter logos, a stray `.jshintrc`, or a hand-edited `CHANGELOG.md` in a changesets repo.
- [should] When something looks unnecessary but might be intentional, ask about it ("Do we need this?") instead of asserting.

## Readability and control flow

- [should] Prefer early returns and guard clauses over wrapping the main logic in an `if`. Invert the condition when that removes a level of nesting.
- [should] No `else` after a `return`.
- [should] No nested ternaries. A ternary that spans several lines is easier to read as an `if` with an early return.

## Naming

- [should] Booleans start with `is`, `has`, `should` or `can`.
- [should] Event handlers and callback props start with `on` (or `handle` for the internal handler). Functions are named with a verb: `getBrandingPreference`, not `branding`.
- [should] Module-level constants are `SCREAMING_SNAKE_CASE`.
- [should] Names say what the thing is. Stay consistent with the naming already in the codebase and in sibling SDKs: don't mix `signIn` with `logout`, or `snake_case` with `camelCase` keys in the same config.
- [should] File names follow the repo's existing convention. Don't introduce a new casing style for files in a folder.

## No hardcoding

- [should] Magic strings, numbers, regexes and URLs go in a constants file, an enum-like union, or config.
- [should] Product names, URLs, tenant names and feature flags come from config, not literals in the code.
- [should] Reuse an existing constant when one exists, rather than redefining it.
- [should] New behaviour is driven by config or data (for example, a field in a template), not by special-casing one item in code.

## Reuse

- [should] Don't duplicate a component, utility, type, validation or workflow step that already exists. Point to the existing one.
- [should] Extract repeated code into a shared component, helper, include or composite action when it appears more than once.
- [should] Question thin wrappers that add nothing ("Do we really need this wrapper?"), and new dependencies for things the repo can already do (for example, adding `lodash` for one helper).

## Error handling

- [must] Errors are not swallowed. A promise chain or `try` has a `catch` that either recovers, shows the user an error, or logs through the repo's logger.
- [should] `JSON.parse` on anything not created in the same function is wrapped in `try`/`catch` with a fallback.
- [should] Throw or return the project's own error types and error codes, not plain strings.
- [should] Errors from upstream services are not passed on to callers or rendered as-is.
- [should] Timers, listeners and subscriptions are cleaned up, including on the error path (`finally`).

## Comments and docs

- [should] Comments explain why: a constraint, an edge case, or an ordering requirement. Not what the next line does.
- [should] Comments are full sentences ending with a period.
- [should] An `eslint-disable` names the specific rule it disables, and is scoped to the next line where possible.

## Security

- [must] Links that open a new tab (`target="_blank"`, `window.open`) set `rel="noopener noreferrer"`.
- [must] No secrets, tokens or credentials in code, config or tests.
- [should] Output rendered into HTML uses the right encoder for that context.
- [should] New external URLs or scripts are checked against the CSP, and temporary CSP allowlist entries are tracked for removal.

## Scope of the PR

- [should] Config changes that need a matching change elsewhere mention it. Examples: a deployment config change needs the matching deployment change; an SDK change needs the sibling SDKs updated. Ask for the link if it's missing.
- [should] A fix that belongs in more than one place (sibling SDKs, the upstream repo) is ported there, or a follow-up is tracked.
- [should] Behaviour changes and bug fixes come with tests, or the PR says why there are none. A bug fix comes with a regression test that would fail without it.
- [should] The PR body says what problem it solves and what was and wasn't verified.
