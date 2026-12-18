#!/usr/bin/env bash
# Instala as skills deste repositorio no Claude Code e no Codex (macOS/Linux/WSL).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
for dest in "$HOME/.claude/skills" "$HOME/.codex/skills"; do
  mkdir -p "$dest"
  for d in "$here"/skills/*/; do
    cp -r "$d" "$dest/$(basename "$d")"
    echo "OK $(basename "$d") -> $dest"
  done
done
