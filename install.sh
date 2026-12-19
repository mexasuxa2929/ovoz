#!/usr/bin/env bash
# Ovoz — o'rnatish skripti
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STATE_DIR="$HOME/.local/share/ovoz"
BIN_DIR="$HOME/.local/bin"
VENV_DIR="$STATE_DIR/venv"

mkdir -p "$STATE_DIR" "$BIN_DIR"

echo "→ Virtual muhit yaratilmoqda: $VENV_DIR"
if [ ! -x "$VENV_DIR/bin/python" ]; then
    python3 -m venv "$VENV_DIR"
fi

echo "→ Kutubxonalar o'rnatilmoqda..."
"$VENV_DIR/bin/pip" install -q --upgrade pip
"$VENV_DIR/bin/pip" install -q -r "$SCRIPT_DIR/requirements.txt"

echo "→ Skriptlar nusxalanmoqda..."
cp "$SCRIPT_DIR/ovoz" "$BIN_DIR/ovoz"
cp "$SCRIPT_DIR/mpris_toggle.py" "$STATE_DIR/mpris_toggle.py"
sed -i "1s|.*|#!$VENV_DIR/bin/python|" "$BIN_DIR/ovoz"
chmod +x "$BIN_DIR/ovoz" "$STATE_DIR/mpris_toggle.py"

echo "✓ Tayyor. Endi: ovoz --menu"
