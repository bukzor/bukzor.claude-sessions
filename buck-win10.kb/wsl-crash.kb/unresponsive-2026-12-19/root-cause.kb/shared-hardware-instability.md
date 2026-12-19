---
status: viable
---
# The same marginal hardware behind the sibling incident's bank-5/22 MCEs

The fabric/memory at XMP, or power delivery, could cause PCIe or GPU
misbehaviour as well as MCE resets (../../wsl-crash-2026-12-07/root-cause.md).
The only evidence is the same machine, the same game, and one day apart. The
two signatures differ (MCE reset vs. live hang). A kernel dump that blames the
GPU driver would not rule this out. Several hangs across BIOS/XMP changes
would be needed.
