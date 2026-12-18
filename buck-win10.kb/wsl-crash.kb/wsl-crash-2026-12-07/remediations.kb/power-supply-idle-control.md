---
status: proposed
requires-sudo: true
---
# Set BIOS "Power Supply Idle Control" to "Typical Current Idle"

This is the standard mitigation for Zen 2 resets at idle. If crashes continue,
also disable Global C-states as a test. Change one knob per interval so the
crash rate can attribute the fix; the mean interval is about 3 weeks.
