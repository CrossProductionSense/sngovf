#!/usr/bin/env bash
# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/com.blitzkrieg.onchain-pull.plist"
DST="$HOME/Library/LaunchAgents/com.blitzkrieg.onchain-pull.plist"
mkdir -p "$HOME/Library/LaunchAgents"
cp "$SRC" "$DST"
launchctl bootout "gui/$(id -u)" "$DST" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$DST"
echo "Installed and started com.blitzkrieg.onchain-pull (hourly rolling 30d incremental pull)."
