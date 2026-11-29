# windows-dev-tool-cleanup.kb

The record of removing developer tools from buck-win10's Windows side: the
scripts as they were run, their raw logs, and `winget list` snapshots from
before and after. `../windows-dev-tool-cleanup.md` gives the reasoning and
the outcome.

- Names follow `YYYY-MM-DD-NNN-slug`. Each `NNN` is one step. A script and
  its log share the step's number (`-001-uninstall.sh` and `-001-uninstall.log`).
  A script's helper files go in the sibling `<script>.d/`.
- Keep a script as it was when it ran, including the user's edits. Fix a
  defect in a new step, not by editing an old one, so that each log still
  matches its script.
- Logs are raw: carriage returns and winget's progress spinners stay in.
- Out of scope: WSL-side tooling, and Windows changes unrelated to developer
  tools. Those belong to their own entries.
