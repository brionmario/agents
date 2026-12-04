# JSP

Applies to `.jsp` files, typically login, portal and account pages.

- [must] Inline JavaScript in JSP is ES5, because it isn't transpiled. Use `var` and `function`, with no arrow functions, `let`, `const`, template literals, optional chaining or spread.
- [must] Values written into HTML, attributes or inline JS use the encoder for that context (`Encode.forHtml`, `Encode.forHtmlAttribute`, `Encode.forJavaScript`), not `forJava`.
- [should] The license header is at the very top, above the `DOCTYPE` and page directives, followed by a blank line. Set `<%@ page contentType="text/html;charset=UTF-8" %>` where the repo does.
- [should] Styles go in the theme or stylesheet, not inline `style` attributes or `<style>` blocks in the page.
- [should] Repeated markup becomes a reusable JSP include.
- [should] Java locals are camelCase. Use `StringUtils.isBlank` and the existing constants classes rather than hand-rolled checks and literals.
