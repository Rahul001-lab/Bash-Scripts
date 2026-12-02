#!/bin/bash
# Detects newly connected USB devices.

set -u

STATE_DIR="$HOME/.usb_monitor"
PREVIOUS="$STATE_DIR/previous_devices.txt"
CURRENT="$STATE_DIR/current_devices.txt"

mkdir -p "$STATE_DIR"

if ! command -v lsusb >/dev/null 2>&1; then
    echo "Error: lsusb is not installed."
    echo "Install it using: sudo apt install usbutils"
    exit 1
fi

lsusb | sort > "$CURRENT"

echo "========================================"
echo "       USB DEVICE SECURITY MONITOR"
echo "========================================"

if [ ! -f "$PREVIOUS" ]; then
    echo "First scan: saving current USB devices."
    cp "$CURRENT" "$PREVIOUS"
    cat "$CURRENT"
    exit 0
fi

echo
echo "[+] Newly detected devices:"
echo "----------------------------------------"

NEW_DEVICES=$(comm -13 "$PREVIOUS" "$CURRENT")

if [ -n "$NEW_DEVICES" ]; then
    echo "$NEW_DEVICES"
else
    echo "No new USB devices detected."
fi

echo
echo "[-] Disconnected devices:"
echo "----------------------------------------"

REMOVED_DEVICES=$(comm -23 "$PREVIOUS" "$CURRENT")

if [ -n "$REMOVED_DEVICES" ]; then
    echo "$REMOVED_DEVICES"
else
    echo "No USB devices disconnected."
fi

echo
echo "[+] Updating device records..."

cp "$CURRENT" "$PREVIOUS"

echo "USB scan completed."
