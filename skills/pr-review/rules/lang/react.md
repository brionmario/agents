# React

Applies when the PR changes `.tsx` or `.jsx` files.

## Components

- [must] Hooks are called only at the top level of a component or custom hook. Never inside loops, conditions, helper functions, or after an early return. When a helper needs a hook's value, read it in the component and pass it in.
- [should] Function components only. Type them the way the rest of the repo does (`FC<P>`, `FunctionComponent<P>`, or `function X(props: P): ReactElement`). Don't introduce a different style in one file.
- [should] Props have a named interface (`XProps`, or `XPropsInterface` in repos that use that suffix). Every prop has a doc comment.
- [should] Defaults come from destructuring (`isOpen = false`), not `defaultProps`.
- [should] Order inside a component: props destructuring, then hooks and selectors, `useState`, `useCallback` or `useMemo`, `useEffect` (effects with no dependencies before those with dependencies), then local functions, then the `return`.
- [should] Side effects live in `useEffect`, not in the render body. Effects clean up the timers, listeners and subscriptions they create. Use a `useRef` guard for something that must happen only once.
- [should] Use `<>…</>` instead of a wrapper `div` that exists only to group children.
- [should] Reuse the design-system or shared component library's components rather than building another button, modal, list or divider.
- [should] Keep a helper inside the component's file if only that component uses it.
- [nit] Use `useMemo` and `useCallback` for derived values or handlers with real dependencies, or handlers passed to effects and memoised children. Don't wrap everything, and don't add `React.memo` without a measured reason.

## Rendering

- [should] Conditional rendering uses `cond && ( … )`, or an early `return null` or loading state, rather than a ternary that renders `null`.
- [should] When a ternary renders JSX on both sides, use one line each for the condition, `? (`, the JSX, `) : (`, the JSX and `)`. Multi-line JSX is wrapped in parentheses, including inside props.
- [should] Loading, empty, error and success states are all handled.
- [should] Lists use a stable `key`, not the array index when the list can reorder or filter.

## User-facing text and accessibility

- [must] No hardcoded user-facing strings. Text goes through the repo's i18n (`t("ns:key")` or `<Trans>`), with plurals and interpolation done by i18n rather than by string concatenation or manual plural logic.
- [should] New i18n keys are added to the default locale (en-US) in the same PR. Ask about other locales if the repo keeps them in sync.
- [should] Icon-only buttons and visual-only states have an `aria-label`, and that label is translated too.
- [should] Components expose the repo's test id attribute (`data-componentid` in WSO2 repos) and pass suffixed ids to child components.
