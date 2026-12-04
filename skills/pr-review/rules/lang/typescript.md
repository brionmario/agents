# TypeScript

Applies when the PR changes `.ts` or `.tsx` files.

## Types

- [must] No new `any`. Use a real type, a generic, or `unknown` narrowed with `instanceof` or a type guard. `any` is tolerated only in tests, or with a comment explaining why nothing else works.
- [should] Caught errors are typed `unknown` (`catch (error: unknown)`, `.catch((error: unknown) => …)`), or a bare `catch {` when the error isn't used.
- [should] Exported and top-level functions declare an explicit return type, including `: void` and `: Promise<void>`. Small inline lambdas can rely on inference.
- [should] Annotate variables (`const x: T = …`) where the repo's lint config or existing code does. Don't require it in repos that rely on inference.
- [should] Event handlers type their event (`ChangeEvent<HTMLInputElement>`, `SyntheticEvent`). `useState<T>`, `useRef<T>` and `createContext<T>` have their type argument when it can't be inferred from the initial value.
- [should] Use `interface` for object shapes and props, and `type` for unions, function signatures, `Record` maps and intersections.
- [should] New closed sets of values are string-literal unions, not enums. Don't convert existing enums in an unrelated PR.
- [should] Reuse types the library, SDK or codebase already exports (`BaseConfig["endpoints"]`, `GenericIconProps["icon"]`) rather than writing a parallel one.
- [nit] Fixed sets and values are read-only: `ReadonlySet`, `readonly` arrays, `static readonly` class constants.
- [nit] Generic parameters are named `T` or `TThing`, and default to `unknown` where a default makes sense.
- [nit] Type-only imports use `import type`.

## Docs

- [must] Every member of an exported interface or props type has its own `/** … */` doc comment. Boolean members start with "Whether …".
- [should] Exported functions, hooks, components and classes have a JSDoc block: a prose description in full sentences, then `@param name - description` for each parameter, and `@returns …`. Add `@throws {Type}` when the function throws, and `{@link X}` for cross-references.
- [nit] Use `@example` for public SDK APIs whose usage isn't obvious. Mark internal-only members with `@internal`.

## Modules

- [should] One main symbol per file, named after the file, re-exported by name from the package's `index.ts` barrel. Follow the repo's own choice of default or named export for that symbol.
- [should] Relative imports within a package. Don't deep-import another package's internals; use its public entry point.
- [nit] Don't leave a redundant default export next to a named export of the same thing.
