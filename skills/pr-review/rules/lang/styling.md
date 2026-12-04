# Styling

Applies to CSS, SCSS and LESS files, and to style props and `sx` in components.

- [must] Changing a shared or global style (a base component, a theme variable, an unscoped class) is checked against everywhere it's used. Prefer a variation, modifier or scoped class over changing the base.
- [should] Use theme tokens and variables for colour, spacing, radius, typography and shadows, never raw hex or pixel values, so themes and dark mode keep working. In MUI or Oxygen UI that means palette and spacing keys in `sx` (`borderColor: "divider"`, `p: 2`).
- [should] No inline `style={{ … }}`. Use `sx`, the theme or the stylesheet the repo uses.
- [should] No `!important`, and no hardcoded heights or widths for content that can grow. Layouts use flex or grid and work for any number of items.
- [should] In MUI or Oxygen UI code, use the library's components and `sx` rather than helper classes or a new custom CSS file.
- [should] New class names are scoped or namespaced to the feature, and follow the repo's casing convention (usually kebab-case). Style the container, not a bare element selector like `tr`.
- [should] Styles go in the right layer: a reusable variation in the shared theme, a page-specific style next to the page.
