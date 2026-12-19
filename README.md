![Linux Auditd Baseline](banner6.jpg)

# Linux Auditd Baseline

A minimal, production-ready Linux `auditd` baseline (Ubuntu/Debian) applying 5 essential file integrity and tampering detection controls out of the box.

## Included Controls

- `Watch Identity` — Monitors `/etc/passwd`, `/etc/shadow`, `/etc/group`, and `/etc/gshadow` for unauthorized account or password hash edits (`-k identity`).
- `Track Sudoers` — Watches `/etc/sudoers` and `/etc/sudoers.d/` to catch silent privilege escalation rules (`-k sudo_changes`).
- `Guard SSH Config` — Monitors `/etc/ssh/sshd_config` and `/etc/ssh/sshd_config.d/` for SSH hardening downgrades (`-k ssh_config`).
- `Searchable Keys` — Tags every kernel audit event with structured `-k` keys and an `8192` event buffer for instant `ausearch` filtering.
- `Immutable Mode` — Includes `-e 2` lock support to block live audit rule tampering until reboot, even by `root`.

## Quick Start

```bash
git clone [https://github.com/KerlixOS/linux-auditd-baseline.git](https://github.com/KerlixOS/linux-auditd-baseline.git)
cd linux-auditd-baseline
chmod +x auditd-baseline.sh audit-check.sh
sudo ./auditd-baseline.sh
