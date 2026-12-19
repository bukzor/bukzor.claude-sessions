# GPU and crash-dump configuration (as of 2026-12-19)

- GPU: AMD Radeon RX 5600 XT (Navi 10, 6 GB), driver 32.0.21043.5001 dated
  2026-03-02. A Parsec Virtual Display Adapter (0.45) is also installed.
  Source: ../evidence.kb/2026-12-19-010-gpu-identity-and-display-driver-version.md
- Crash dumps: CrashDumpEnabled=3 (small), AutoReboot=1, fixed 27 GB pagefile.
  No CrashOnCtrlScroll. Keyboards are kbdhid.
  Source: ../evidence.kb/2026-12-19-016-crash-dump-readiness-crashcontrol-crashonctrlscroll-pagefile-keyboard-services.md
- CPU, board, BIOS, and the LHM recorder and its guard are described in the
  sibling kb: ../../wsl-crash-2026-12-07/environment.kb/monitoring.md. The
  recorder was healthy for this incident: sensor columns present, 1 s rows.
