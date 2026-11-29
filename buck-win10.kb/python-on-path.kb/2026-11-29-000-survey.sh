#!/bin/bash
# Snapshot which interpreter answers each python name, plus every venv's base
# interpreter. Run from an interactive shell in ~ (so direnv has applied).
# usage: 2026-11-29-000-survey.sh LABEL   -> 2026-11-29-000-survey.LABEL.log
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

show() {
  printf '== %s\n' "$1"
  which -a "$1" || : "not on PATH"
  if command -v "$1" >/dev/null; then "$1" -V 2>&1 || : "found but fails to run: $?"; fi
}

main() {
  label="$1"
  exec > >(tee "${0%.sh}.$label.log") 2>&1
  if (( DEBUG > 0 )); then set -x; fi
  cd ~
  date -Is
  for name in python python3 python3.12 python3.13 python3.14 python3.15 pip pip3; do
    show "$name"
  done

  printf '== venvs (base interpreter)\n'
  ( find ~ -xdev \( -name mnt -o -name trash -o -path ~/.cache -o -name node_modules -o -name .git \) -prune \
      -o -name pyvenv.cfg -type f -print ||
    : "some directories unreadable: $?"
  ) |
    sort |
    xargs -d'\n' -r grep -H '^home' \
  ;
}

main "$@"
