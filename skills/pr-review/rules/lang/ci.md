# CI and workflows

Applies to GitHub Actions workflows and composite actions.

- [should] Third-party actions are pinned to a full commit SHA with a version comment: `uses: actions/checkout@<sha> # v4.2.2`.
- [should] Each workflow opens with a comment explaining what it does and when it runs.
- [should] Node versions come from the LTS line, through a matrix or `.nvmrc`, not a hardcoded old version. Install from the workspace root.
- [should] Steps that appear in more than one workflow become a composite action.
- [should] Secrets are passed through `secrets.*` and never echoed. Permissions are the minimum the job needs.
- [nit] Follow the repo's naming for jobs and steps, including its emoji prefixes if it uses them.
