# thunder-id frontend rules

These apply when a thunder-id PR touches frontend files (see `rules.yaml`).

<!-- Replace these examples with your own rules. -->

## TypeScript
- [must] No new `any`. Use a real type, `unknown`, or a generic.
- [should] Exported functions, components and hooks have explicit types and JSDoc.

## React
- [must] Hooks follow the rules of hooks, and effect dependency arrays are complete.
- [should] No direct DOM access in components; use refs.
- [should] User-facing strings go through i18n, not hard-coded text.

## Styling and accessibility
- [should] Interactive elements are keyboard reachable and have accessible names.
- [nit] Use design tokens rather than hard-coded colours and spacing.
