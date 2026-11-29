#!/usr/bin/env bash
# Point Cursor's user dirs at this repo. Safe to re-run.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
CURSOR_HOME="${CURSOR_HOME:-$HOME/.cursor}"

link_dir() {
  local src="$1" dest="$2"
  if [[ ! -d "$src" ]]; then
    echo "missing source: $src" >&2
    exit 1
  fi
  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink "$dest")"
    if [[ "$current" == "$src" ]]; then
      echo "ok  $dest"
      return
    fi
    echo "refusing: $dest already points at $current" >&2
    exit 1
  fi
  if [[ -e "$dest" ]]; then
    local backup="${dest}.pre-slaves"
    if [[ -e "$backup" ]]; then
      echo "refusing: backup already exists: $backup" >&2
      exit 1
    fi
    mv "$dest" "$backup"
    echo "backed up $dest -> $backup"
  fi
  ln -s "$src" "$dest"
  echo "linked $dest -> $src"
}

link_dir "$ROOT/skills" "$CURSOR_HOME/skills"
link_dir "$ROOT/rules" "$CURSOR_HOME/rules"
link_dir "$ROOT/agents" "$CURSOR_HOME/agents"
