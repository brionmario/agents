# thunder-id rules

These apply to every PR in a `thunder-id/*` repo.

## Headers and commits

- [must] New source files start with the ThunderID header:
  ```
  // Copyright <year> The ThunderID Authors
  // SPDX-License-Identifier: Apache-2.0
  ```
  Use the comment syntax of the file type (`#` for YAML and shell, `<!-- -->` for HTML and Markdown).
- [must] Every commit has a `Signed-off-by:` line that matches the commit author (DCO).
- [should] One commit per PR.
- [should] Commit messages and PR titles are plain imperative sentences in sentence case, with no conventional-commit prefix (`feat:`, `fix:`) unless the repo's history uses one. Code goes in backticks.

## PR body

- [should] The PR fills in the repo's PR template. Purpose states the problem with evidence (error text, a run link, a screenshot); Approach explains the change; the checklist is ticked honestly, with anything not verified left unticked.
- [should] UI changes include before and after screenshots, in both light and dark themes.
- [should] In `javascript-sdks`, the PR has one of the `Type/New Feature`, `Type/Improvement`, `Type/Bug` or `skip-changelog` labels.

## Cross-repo

- [should] An SDK change is mirrored in the sibling SDKs (JavaScript, iOS, Android, Flutter, Python), or a follow-up issue is linked for each.
- [should] Behaviour that differs by configuration is driven by config, not by checks on an index, a name, or one specific app.
- [should] Recurring review points get encoded somewhere reusable (a lint rule, a CodeRabbit instruction, an `AGENTS.md` entry, or an agent skill) rather than repeated in every review. Suggest it when the same issue shows up again.
