#!/bin/bash
# Make uv the owner of `python`/`python3`, at the latest stable (3.15):
#  - brew-install a current uv: the distro's /usr/bin/uv (0.10.2, Alpine 3.23)
#    knows only 3.15.0a5. /usr/bin/uv stays: the deadlock-builds runit service
#    runs `uv` with PATH=/usr/bin:/bin.
#  - delete the two identical `python3 "$@"` wrappers (since a6c2bcf, 2023)
#  - have uv link its managed 3.15 into ~/.local/bin as python, python3
# Leaves ~/bin/shim/{pip,pydoc} alone; they run `python -m ...`.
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
  brew install uv
  hash -r
  : 'expect brew uv first, 0.13.x'
  which -a uv
  uv --version
  uv python list --only-downloads 3.15

  rm -- bin/python bin/shim/python
  uv python install --default 3.15
  hash -r
  : 'expect ~/.local/bin first for both, 3.15.x'
  which -a python python3
  python -V
  python3 -V
  pip --version
}

main "$@"
