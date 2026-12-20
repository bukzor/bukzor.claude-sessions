---
status: confirmed
evidence: [../evidence.kb/2026-12-20-025-user-account-of-the-freeze.md]
---
# Input stalled system-wide while the game kept rendering; the secure desktop was responsive

From the user's account:

- **Input:** the cursor moved about 1% of the time, in bursts of 100 ms to 10 s.
  The Num Lock LED mostly didn't toggle. That LED round-trips through
  win32k's raw input thread (RIT) and back down to kbdhid, so the keyboard
  path was stalled too, not only the cursor.
- **Rendering and audio:** the game kept animating about 50% of the time.
  Audio played about 20% of the time.
- **Correlation:** the three dropouts were only loosely correlated.
- **Secure desktop:** Ctrl+Alt+Del took about 90 s to register, then the
  secure desktop was fully responsive. Choosing Task Manager returned to the
  stalled state.
- **No recovery:** quitting the game didn't help.

The 90 s Ctrl+Alt+Del delay matches the sampler's 66–95 s row gaps
(sampler-stalled-85s.md): something released roughly every 85 s. A
GPU that keeps rendering rules out a hung GPU *engine*. What stalled sits on the
CPU side, and the user desktop, unlike the secure one, made it worse.
