---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 9997a824-763e-4c2e-ae78-7ce6bc23a5e6 # penguin: planned it
  started: 2026-12-02T10:42:00-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Remote Wake (buck-win10)

Make buck-win10 reachable from anywhere (Tailscale, then ssh into WSL)
whatever state it is in. Planned on penguin 2026-12-02. All the work
happens on buck-win10.

## Already in place (per the user)

- WSL starts at Windows boot.
- Tailscale and sshd start at WSL boot (runit, `/etc/service`).

## Findings (2026-12-02, from penguin)

- Tailscale was down (last seen 2026-12-01 18:30 CST), but Windows
  answered on the LAN at `192.168.87.21` (ping; tcp 445/135/139 open), so
  only WSL was down. The user had shut it down.
- Penguin can't send wake-on-LAN (WOL): Crostini sits behind ChromeOS NAT,
  so its broadcasts never reach the LAN, and there's no bridged option on
  stock ChromeOS.
- buck-win10's MAC address is unknown. The Google Wifi local API
  (`http://onhub.here/api/v1/connected-devices`) returns 401 without
  Google auth; its unauthenticated `status` doesn't list devices. The
  Google Home app shows the MAC.

## Plan

> [!DRAFT] 2026-12-02: this covers every case from the WAN except a cold
> boot, with no new always-on device.

- [ ] Never sleep on AC: `powercfg /change standby-timeout-ac 0` and
      `powercfg /change hibernate-timeout-ac 0`. This takes care of
      "wake if sleeping".
- [ ] Keep WSL up: a Task Scheduler job, every 5 minutes, running
      `wsl.exe -d <distro> -e true`. That starts WSL if it's down, and
      runit brings up Tailscale and sshd. A deliberate `wsl --shutdown`
      will be undone within 5 minutes; decide whether it needs a pause
      switch.
- [ ] BIOS: "restore on AC power loss" set to power on, so a power outage
      doesn't leave the machine off. Also the prerequisite for the smart
      plug below.
- [ ] Record facts that are still unknown: Ethernet or Wi-Fi, MAC
      address, the WSL distro name, and the networking mode
      (`networkingMode` in `%UserProfile%\.wslconfig`).

## Addendum: optional

> [!@bukzor] 2026-12-02: the smart plug is an optional future improvement.

- [ ] Smart plug (with the BIOS AC-restore setting above): cold boot from
      the WAN through the plug's cloud app. Cut power only when the
      machine is already off or hung.
- [ ] Windows-side foothold: Tailscale for Windows plus the Windows
      OpenSSH server, so `ssh` can run `wsl ...` when WSL is down.
      Coexists with WSL's Tailscale under NAT networking. Check first
      whether mirrored networking conflicts.
- [ ] A wake-on-LAN bastion, only if sleep stays enabled: an always-on LAN
      device running Tailscale and `wakeonlan` (e.g. a Raspberry Pi
      Zero 2 W). WOL from fully off also needs Ethernet, BIOS wake
      enabled, and Windows fast startup off.
