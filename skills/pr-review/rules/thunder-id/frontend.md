# thunder-id frontend rules

These apply when a thunder-id PR touches frontend files (see `rules.yaml`). They add to the global TypeScript, React and styling rules.

- [must] No hardcoded user-facing text. Every string goes through `t("ns:key", "Default")`, and the en-US translation is added in the same PR.
- [should] Styling uses MUI or Oxygen UI with `sx` and theme tokens. No new `custom.css` or helper classes, and no values copied from the theme as literals.
- [should] Theme changes follow the existing theme structure and the Console theme contract, rather than overriding one component in place.
- [should] Layouts work for any number of items (cards, steps, options). No index-specific special cases.
- [should] Don't add `lodash` or similar utility libraries. Use the in-house utils or a few lines of plain TypeScript.
- [should] Check new UI for SSR safety (no `window` or `document` at module scope) and avoid needless re-renders in lists.
