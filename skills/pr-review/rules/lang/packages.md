# Packages and releases

Applies to `package.json`, changesets and release config.

- [should] In repos that use changesets, every PR that changes shipped code adds a changeset. It lists every affected package, uses the right bump (usually `patch`; `minor` only for new features; `major` only for breaking changes), and describes the user-visible change in a full sentence.
- [should] Don't edit `CHANGELOG.md` by hand where changesets generate it.
- [should] A vulnerable transitive dependency is fixed with an `overrides` or `resolutions` entry in `package.json`, not by editing only the lockfile.
- [should] Peer dependency ranges are as wide as actually works, not pinned to one version.
- [should] A new package starts at version `0.1.0`. Placeholder versions in source are `0.0.0`.
- [should] New dependencies are justified. Prefer what the repo or platform already provides.
