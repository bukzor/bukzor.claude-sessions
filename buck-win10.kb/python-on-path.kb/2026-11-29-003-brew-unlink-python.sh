#!/bin/bash
# Take brew's python@3.15 off PATH without uninstalling it. It's a dependency
# (ffmpeg glib pulseaudio sdl2-compat sdl3 whisper.cpp; mason's basedpyright
# venv), not something we asked for. Dependents reach it via opt/, which
# unlink keeps. Undo: `brew link python@3.15`.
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
  brew unlink python@3.15
  hash -r
  : 'expect no /opt/homebrew or linuxbrew entries'
  which -a python3 pip3
  ( which -a python3.15 || : "gone from PATH, as intended: $?" )
  : 'dependents still run'
  ffmpeg -version | sed -n 1p
  ~/.vim/data/mason/packages/basedpyright/venv/bin/python -V
  basedpyright --version
}

main "$@"
