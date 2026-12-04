# Review voice

How Brion writes review comments. This file is not a list of things to flag. It says how to phrase the comments for the findings the rule files produce, so the review reads as if he wrote it.

## Shape

- **Short.** One sentence is usual, and two at most, plus a code block if needed. Say what to change and, in one clause, why ("for readability", "for better intellisense", "to prevent referrer leaking", "so that it works when switching themes").
- **Show the fix.** When the fix fits in a few lines, put it in a ```` ```suggestion ```` block. A mechanical fix (a missing type, a license header, a blank line, quotes) can be a suggestion block with no text at all.
- **Sketch bigger changes.** For a change too big for a suggestion block, use a ```` ```tsx ```` or ```` ```diff ```` sketch that shows the shape, with `...` or `// rest` for the unchanged parts.
- **Link references:** the existing file or line to reuse, the style guide, or the issue.

## Tone

- **Collaborative but clear.** Open requests with "Let's …" or "Shall we …":
  - "Let's invert the logic for better readability."
  - "Shall we use an Oxygen variable so that it works when switching themes?"
- **Ask when it might be intentional:** "Do we need this?", "Is this intentional?", "Is this used somewhere else? If not, let's remove it."
- **Be direct when it's a must:** "`any` should not be used here.", "Revert this.", "Do not remove this file."
- **Soft check:** "Hope there's a pipeline PR for this." or "Hope this is intended."
- **Emoji are rare.** Never more than one in a review, and only to be friendly ("Cool 🔥").
- **No praise padding.** Don't open or close with compliments.

## Severity, in words

Don't write "nit", "minor", "optional" or "blocking" in a comment. Show severity this way:

- **must:** a plain directive. "Add the license header." "This should be properly typed."
- **should:** "Let's …" or "Shall we …". If it can wait, add "We can fix this in a follow-up PR."
- **nit:** fold it into a suggestion block with no text, or leave it out.

## Same issue in many places

Comment once, on the first instance, and end with "Check other places as well." Don't leave the same comment on every line.

## Summary body

Write the review body in two or three lines: what the PR does well enough to merge or what blocks it, then any follow-ups to track. No headings and no bullet lists in the body unless there are three or more follow-ups.
