# Global rules

These apply to every PR, whatever the repo.

<!-- Write each rule as something a reviewer can check against the diff.
     Mark severity so the reviewer knows what blocks a merge:
       [must]   blocks merge
       [should] worth fixing, does not block
       [nit]    style or taste; batch these, don't nag -->

## Correctness
- [must] No obvious bugs: wrong conditions, unhandled null/undefined, off-by-one errors, swallowed errors.
- [must] No secrets, tokens or credentials in code, config or tests.

## PR hygiene
- [should] The PR description says what changed and why.
- [should] Behaviour changes come with tests, or the PR explains why there are none.
- [nit] No leftover debug logging, commented-out code or TODOs without an issue link.

## Tone
- Explain *why* something should change, not only *what*.
- Suggest a concrete fix (a ```suggestion block when it fits on a few lines).
- Don't comment on things the linter or formatter already enforces.
