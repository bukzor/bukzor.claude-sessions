#!/bin/bash
# Uninstall leftover Windows-side developer tools, run from WSL.
# Groups go from most to least confident; inside a group, most-recommended first.
# Review it and edit it; comment out any line you want to keep.
#
# A failed uninstall doesn't stop the script: it's noted, and the list is
# printed at the end. MSI error 1603 usually means the uninstaller needed admin
# rights (this morning each such failure succeeded on retry), so rerun that
# line from an elevated terminal, or remove the package through UniGetUI.
#
# Deliberately not listed (keep these): uv (bin/winpy needs uv.exe and its
# managed cpython-3.14.4), and WinDbg (for the *.mdmp crash dumps that winpy
# collects).
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

failed=()

# usage: uninstall ID [WINGET-ARGS...]
uninstall() {
  if ! (cd /mnt/c && winget.exe uninstall --exact --id "$@" --accept-source-agreements); then
    failed+=("$*")
  fi
}

high() {
  : 'rustup: only a Windows MSVC toolchain plus cargo-binstall and cargo-update,
     which nothing uses; WSL has its own. `self uninstall` also deletes
     %USERPROFILE%\.cargo and \.rustup (~2.6 GB), removes .cargo\bin from the
     Windows PATH, and drops the installed-apps entry, so winget is not needed.'
  if ! (cd /mnt/c && rustup.exe self uninstall -y); then
    failed+=('rustup self uninstall')
  fi

  : 'neovim-qt: a GUI front-end only; its nvim.exe went with Neovim 0.12.3.'
  uninstall equalsraf.neovim-qt

  : 'Vulkan SDK 1.2.198.1 (2021): the AMD driver supplies the Vulkan runtime.'
  uninstall KhronosGroup.VulkanSDK

  : 'Python Install Manager and the pythoncore-3.14 it installed: a second
     Windows Python. winpy uses the one uv manages. Remove the runtime first,
     using the manager, then the manager itself. --purge removes only what the
     manager owns: `py list` reports uv'\''s Astral\CPython3.14.4 as "cannot
     be uninstalled".'
  if ! (cd /mnt/c && py.exe uninstall --purge --yes); then
    failed+=('py uninstall --purge')
  fi
  uninstall Python.PythonInstallManager
}

medium() {
  : 'Two JDK 18 installs (both out of support) and JDK 17. Android Studio and
     Minecraft each bundle their own Java. Keep 17 if some Windows app wants a
     system-wide Java.'
  uninstall Oracle.JDK.18 --version 18.0.0.0
  uninstall Oracle.JDK.18 --version 18.0.2.1
  uninstall Oracle.JDK.17

  : 'PyCharm Community 2023.1.2: stale, and its bin directory is on the WSL PATH.'
  uninstall 'ARP\Machine\X86\PyCharm Community Edition 2023.1.2'

  : 'Vim 8.2 (2021) and tmux-windows: you edit and multiplex in WSL.'
  uninstall 'ARP\Machine\X64\Vim 8.2'
  uninstall arndawg.tmux-windows

  : 'Android Studio 2021.2: stale. This leaves the SDK behind, in
     %LOCALAPPDATA%\Android\Sdk; delete that by hand. Fire Toolbox ships its own adb.'
  uninstall 'ARP\Machine\X64\Android Studio'

  : 'VS Build Tools 2022: mainly there for rustup'\''s MSVC toolchain. Visual
     Studio Community has its own compilers. Check that VS still builds
     afterwards.'
  uninstall Microsoft.VisualStudio.2022.BuildTools

  : 'IncrediBuild 9.5: a distributed-build add-on from the VS installer.'
  uninstall 'ARP\Machine\X86\XoreaxIncrediBuild'

  : 'Npcap 1.55: a packet-capture driver. Nothing installed uses it (Wireshark
     and nmap are both absent).'
  uninstall 'ARP\Machine\X86\NpcapInst'
}

low() {
  : 'Windows-native C++ and .NET development. Keep these while the Deadlock
     DLL work might need building or debugging native code on Windows.
     Uncomment a line to remove it.'
  uninstall Microsoft.VisualStudio.2022.RemoteTools
  uninstall Microsoft.VisualStudio.2022.Community
  uninstall 'ARP\Machine\X64\{E721FA92-323C-4D00-A821-2124A7451798}'  # .NET SDK 9.0.321 (from VS)
  uninstall 'ARP\Machine\X86\{b72d4013-dd88-405a-9f9d-e88c278dcefe}'  # Windows SDK 10.0.22621
  uninstall 'ARP\Machine\X86\{45e335f3-c807-43b8-9ed1-43666cfcf939}'  # Windows SDK 10.0.26100
}

if (( DEBUG > 0 )); then
  set -x
fi

high
medium
low

: 'Afterwards: remove the dead C:\tools\neovim\nvim-win64\bin entry from the
   Windows PATH (System Properties > Environment Variables). No uninstaller
   owns it.'

if (( ${#failed[@]} > 0 )); then
  printf >&2 'FAILED: %s\n' "${failed[@]}"
  exit 1
fi
