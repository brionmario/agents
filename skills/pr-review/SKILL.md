---
name: pr-review
description: Review someone else's GitHub pull requests against Brion's own review rules, using the pr-reviewer agent for each PR, then post the approved reviews as pending GitHub reviews. Use when asked to review a PR by link or owner/repo#number, or to review all PRs where Brion's review is requested.
argument-hint: "<PR url | owner/repo#number | --requested> [--post]"
disable-model-invocation: true
---

# PR review with personal rules

The reviewing itself is done by the `pr-reviewer` agent, one agent per PR. This skill finds the PRs, runs the agents, shows the drafts and posts what I approve.

The review rules live in this skill's own directory: `rules.yaml` and the `rules/` folder next to this file. Work out that directory's absolute path (the base directory this skill was loaded from) and call it `RULES_DIR`.

## 1. Find the PRs

- A PR link or `owner/repo#number` → that one PR.
- `--requested` → every open PR waiting on my review:
  `gh search prs --review-requested=@me --state=open --json url,repository,number,title,isDraft`
  Skip drafts.

## 2. Review each PR with the agent

Start one `pr-reviewer` agent per PR, each with a fresh context, all in a single message so they run in parallel. Give each one only:

- the PR's `owner/repo`, number and URL,
- `RULES_DIR` (absolute path).

## 3. Show the drafts; do not post yet

- One PR: show the agent's review as it returned it (without the JSON payload).
- Several PRs: first a table (PR, author, verdict, must / should / nit counts), then each review.

Check that each finding points at a line the diff actually changes; drop any that don't. **Never post anything until I say so in chat.** I may say "post all", "post 2 and 3", or ask to drop or reword findings first; apply that to the payload before posting.

## 4. Post (only when I say "post", or passed `--post`)

For each approved PR, write its JSON payload to a temp file and post it as a **pending** review (visible only to me until I submit it on GitHub):

```bash
gh api repos/<owner>/<repo>/pulls/<number>/reviews --method POST --input <file>.json
```

Leaving out `event` keeps the review pending. If GitHub rejects a comment's line, move that comment into the review body and retry. Then list the PR links so I can read each review over and submit it with its verdict.
