#!/bin/bash
# Repair ~/.venv: ~/pyproject.toml names workspace members absent on this
# host, so every `uv sync` in ~ has failed and the venv sits empty (no pynvim
# -> nvim's python3 provider is broken).
#  - prototype.chatfs: clone it (chatfs-cli is a real dependency).
#  - bukzor.rust-practice/claude-jsonl-display/python: drop the member line.
#    The repo is empty on GitHub; the member was only ever on penguin (707335f).
#    It's a member, not a dependency, so plain `uv sync` never installed it
#    anywhere -- dropping it changes only uv.lock.
# Edits ~/pyproject.toml and ~/uv.lock (shared via dotfiles): commit both.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

main() {
  exec > >(tee "${0%.sh}.log") 2>&1
  set -x
  cd ~
  if [[ -d repo/github.com/bukzor/prototype.chatfs ]]; then
    : 'already cloned'
  else
    gh repo clone bukzor/prototype.chatfs repo/github.com/bukzor/prototype.chatfs
  fi

  sed -i '\|"repo/github.com/bukzor/bukzor.rust-practice/claude-jsonl-display/python",|d' pyproject.toml
  if grep -q claude-jsonl-display pyproject.toml; then
    echo >&2 'member line still present; edit pyproject.toml by hand'
    exit 1
  fi

  uv sync
  .venv/bin/python -c 'import pynvim, yaml, ruamel.yaml, pudb, chatfs; print("imports ok")'
  : 'nvim provider: expect "provider ok"'
  nvim --headless '+python3 print("provider ok")' +qa
  git diff --stat -- pyproject.toml uv.lock
}

main "$@"
