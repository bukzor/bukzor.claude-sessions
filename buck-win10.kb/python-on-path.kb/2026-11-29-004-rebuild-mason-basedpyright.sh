#!/bin/bash
# Rebuild mason's basedpyright venv on uv's musl 3.15.
# Mason rebuilt it 2026-11-29 11:00 (before any step here) using brew's
# glibc python3, then first on PATH; pip therefore chose the manylinux
# nodejs-wheel, whose node dies under Alpine's gcompat loader
# (`fcntl64: symbol not found`). With uv's musl python3 first on PATH, the
# musllinux wheel is chosen; a scratch trial ran `basedpyright --version` ok.
# Run from ~ so nvim inherits a PATH without other repos' venvs.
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
  venv=~/.vim/data/mason/packages/basedpyright/venv
  : 'expect ~/.local/bin/python3 first'
  command -v python3
  : 'headless :MasonInstall blocks until the install finishes'
  nvim --headless '+MasonInstall --force basedpyright' +qa
  : 'expect home = ~/.local/share/uv/python/cpython-3.15...musl'
  grep '^home' "$venv/pyvenv.cfg"
  basedpyright --version
}

main "$@"
