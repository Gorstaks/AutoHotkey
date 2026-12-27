# MuteDiscord

When the Discord desktop app comes to the foreground, this script makes one attempt to mute your microphone in Discord. It leaves the Windows microphone settings alone. **Check the microphone icon before relying on it.**

1. Download [MuteDiscord.ahk](MuteDiscord.ahk) and [MuteDiscord.ps1](MuteDiscord.ps1) from main into the same folder. The old 0.0.1 script can unmute you.
2. Run the AHK file with AutoHotkey v1.1 and bring Discord to the foreground. Windows PowerShell must be allowed to run the helper.
3. Check Discord. The script exits after one attempt. Run it again to retry.

The helper looks for one visible, enabled button named exactly **Mute** using Windows UI Automation. It skips **Unmute**, ambiguous results, browser tabs and unrecognized labels. Other languages, changed layouts or inaccessible controls can prevent muting. Discord can still change state between the final check and the click. This is a convenience tool, not a privacy guarantee.

##  License & Disclaimer

This project is intended for authorized defensive, administrative, research, or educational use only.

- Use only on systems, networks, and environments where you have explicit permission.
- Misuse may violate law, contracts, policy, or acceptable-use terms.
- Running security, hardening, monitoring, or response tooling can impact stability and may disrupt legitimate software.
- Validate all changes in a test environment before production use.
- This project is provided "AS IS", without warranties of any kind, including merchantability, fitness for a particular purpose, and non-infringement.
- Authors and contributors are not liable for direct or indirect damages, data loss, downtime, business interruption, legal exposure, or compliance impact.
- You are solely responsible for lawful operation, configuration choices, and compliance obligations in your jurisdiction.

---

<p align="center">
  <sub>Built with care by <strong>Gorstak</strong></sub>
</p>
