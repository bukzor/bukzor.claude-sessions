---
status: disfavored
---
# A process's low-level input hook (overlay, macro tool) blocked the RIT

Low-level keyboard and mouse hooks run on the RIT's path for the desktop
they were installed on, and not on the secure desktop. So this candidate
fits the two facts the GPU story reaches only by inference: all input stalled,
and Ctrl+Alt+Del was responsive (../findings.kb/input-path-stalled-game-kept-rendering.md).
Overlays (Steam, AMD Adrenalin) install such hooks, and the overlay UI was
starved (../timeline.kb/2026-12-19-004-overlay-ui-starved.md). **Against:** Windows bounds each
hook call by LowLevelHooksTimeout and drops hooks that keep timing out, so
a hook alone shouldn't give 85 s stalls. It also doesn't explain the stalled
sensor sampler, the frozen GPU load, or the audio dropouts. **Discriminator:**
the kernel dump's RIT stack (csrss, win32k). It waits either in a hook
callback or in the display driver.
