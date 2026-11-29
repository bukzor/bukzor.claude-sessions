#!/usr/bin/env python3
"""Find glibc-built x86-64 ELF files on this musl host that fail to bind under gcompat.

The failure this hunts (step 003): mason's basedpyright venv, built on brew's
glibc python, got the manylinux node wheel; exec'ing that node goes through
Alpine's gcompat loader, which lacks `fcntl64`.

Check: musl's loader in list mode with libgcompat preloaded -- what gcompat's
`/lib/ld-linux-x86-64.so.2` does at exec, minus running the program (list mode
exits after relocation, before any initializer). Validated 2026-11-29: flags
manylinux node 24.19.0 (`fcntl64: symbol not found`), passes the musllinux one,
and its volta verdict matched running volta.

A lib checked standalone also misses the symbols its host process supplies
(node's `napi_*`, python's `Py*`); those are discounted. A lib in a venv on a
glibc python is loaded by real glibc, so read its verdict with venv-base.

Output, TSV on stdout: verdict, kind, venv-base, path, missing (comma-joined).
  verdict: BROKEN (unresolved non-host symbol, or a dependency fails to load)
    or ok.
  kind: `exe` names glibc's loader; `lib` has no loader but NEEDs libc.so.6.
  venv-base: `home` from the nearest enclosing pyvenv.cfg, else `-`.

usage: 2026-11-29-005-scan-gcompat.py [ROOT...]   (default: ~ /usr/local /opt)
"""

import re
import subprocess
import sys
from collections.abc import Iterable
from pathlib import Path
from typing import NamedTuple

GLIBC_LOADERS = frozenset({"/lib64/ld-linux-x86-64.so.2", "/lib/ld-linux-x86-64.so.2"})
DEFAULT_ROOTS = ("~", "/usr/local", "/opt")
GCOMPAT_LIST = (
    "/lib/ld-musl-x86_64.so.1",
    "--preload",
    "/lib/libgcompat.so.0",
    "--list",
)
# Supplied by the process that loads the lib: node (N-API, libuv, V8, node
# internals) or python.
HOST_SYMBOL = re.compile(r"napi_|node_api_|uv_|_ZN2v8|_ZN4node|_?Py")
MISSING_SYMBOL = re.compile(r"Error relocating [^:]*: (\S+): symbol not found")
LOAD_ERROR = re.compile(r"Error loading shared library (\S+?):")


class Elf(NamedTuple):
    arch: str
    interp: str
    needed: frozenset[str]
    path: Path


def parse_scanelf_line(line: str) -> Elf:
    arch, interp, needed, path = line.split("|", 3)
    return Elf(arch, interp, frozenset(needed.split(",")) - {""}, Path(path))


def kind_of(elf: Elf) -> str | None:
    if elf.arch != "EM_X86_64":
        return None
    elif elf.interp in GLIBC_LOADERS:
        return "exe"
    elif not elf.interp and "libc.so.6" in elf.needed:
        return "lib"
    else:
        return None


def parse_missing(output: str, kind: str) -> list[str]:
    """Unresolved symbols and unloadable deps, minus what a lib's host supplies."""
    symbols = sorted(set(MISSING_SYMBOL.findall(output)))
    if kind == "lib":
        symbols = [s for s in symbols if not HOST_SYMBOL.match(s)]
    loads = sorted({f"load:{lib}" for lib in LOAD_ERROR.findall(output)})
    return loads + symbols


def parse_venv_home(cfg_text: str) -> str:
    for line in cfg_text.splitlines():
        key, _, value = line.partition("=")
        if key.strip() == "home":
            return value.strip()
    return "?"


def load_venv_base(path: Path) -> str:
    cfg = next(
        (p / "pyvenv.cfg" for p in path.parents if (p / "pyvenv.cfg").is_file()), None
    )
    if cfg is None:
        return "-"
    else:
        return parse_venv_home(cfg.read_text())


def run_scanelf(roots: Iterable[str]) -> list[str]:
    result = subprocess.run(
        ("scanelf", "-R", "-m", "-q", "-F", "%a#p|%i#p|%n#p|%F#p", *roots),
        capture_output=True,
        text=True,
        check=True,
    )
    return result.stdout.splitlines()


def run_gcompat_check(path: Path) -> str:
    result = subprocess.run((*GCOMPAT_LIST, str(path)), capture_output=True, text=True)
    return result.stdout + result.stderr


def main() -> None:
    roots = [str(Path(r).expanduser()) for r in (sys.argv[1:] or DEFAULT_ROOTS)]
    elves = [parse_scanelf_line(line) for line in run_scanelf(roots)]
    rows: list[tuple[str, ...]] = []
    for elf in elves:
        kind = kind_of(elf)
        if kind is None:
            continue
        missing = parse_missing(run_gcompat_check(elf.path), kind)
        verdict = "BROKEN" if missing else "ok"
        venv = load_venv_base(elf.path)
        rows.append((verdict, kind, venv, str(elf.path), ",".join(missing)))
    for row in sorted(rows):
        print("\t".join(row))
    broken = sum(row[0] == "BROKEN" for row in rows)
    print(
        f"{len(elves)} ELF files; {len(rows)} x86-64 glibc builds; {broken} BROKEN",
        file=sys.stderr,
    )


if __name__ == "__main__":
    main()
