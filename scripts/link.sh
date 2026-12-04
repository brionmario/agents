#!/usr/bin/env bash
set -euo pipefail

# Dev-only: links this repo's agents and skills into Claude Code without the plugin:
#   agents/<name>.md  -> ~/.claude/agents/<name>.md
#   skills/<name>/    -> ~/.claude/skills/<name>
# Symlinks, so `git pull` keeps them current. Re-run after adding or renaming one.
# Don't use this and the plugin at the same time, or you'll get everything twice.

REPO="$(cd "$(dirname "$0")/.." && pwd)"

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "skip: $dest exists and is not a symlink" >&2
    return
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest -> $src"
}

for f in "$REPO"/agents/*.md; do
  link "$f" "$HOME/.claude/agents/$(basename "$f")"
done
for d in "$REPO"/skills/*/; do
  d="${d%/}"
  link "$d" "$HOME/.claude/skills/$(basename "$d")"
done
