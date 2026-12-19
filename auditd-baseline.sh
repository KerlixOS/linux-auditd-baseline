#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULE_SRC="${SCRIPT_DIR}/99-kerlix-audit.rules"
RULE_DST="/etc/audit/rules.d/99-kerlix-audit.rules"

if [[ $EUID -ne 0 ]]; then
  echo "[ERROR] Run as root: sudo $0"
  exit 1
fi

apt-get update -qq
apt-get install -y -qq auditd audispd-plugins

install -m 0640 -o root -g root "$RULE_SRC" "$RULE_DST"
augenrules --load
systemctl enable --now auditd

echo "[OK] Kerlix Linux auditd baseline applied."
auditctl -l
