#!/usr/bin/env bash
set -euo pipefail

WINDOW="${1:-today}"

if [[ $EUID -ne 0 ]]; then
  echo "[ERROR] Run as root: sudo $0 [today|recent|week]"
  exit 1
fi

for KEY in identity sudo_changes ssh_config; do
  echo "=== AUDIT KEY: ${KEY} (${WINDOW}) ==="
  ausearch -k "$KEY" -ts "$WINDOW" -i 2>/dev/null || echo "No events matched."
  echo ""
done
