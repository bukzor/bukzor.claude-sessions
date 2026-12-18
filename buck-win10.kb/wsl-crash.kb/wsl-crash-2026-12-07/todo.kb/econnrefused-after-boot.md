# Why did Claude Code get ECONNREFUSED from 20:59 to 21:27 after the WSL boot?

This is secondary and not part of the crash. Nothing was listening where the
CLI connects. Check whether a local proxy (claude-mitmproxy) starts late or
not at all after a WSL cold boot.
