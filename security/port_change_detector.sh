#!/bin/bash

# Open Port Change Detector
# Detects changes in listening TCP and UDP ports.

set -u

STATE_DIR="$HOME/.port_monitor"
BASELINE="$STATE_DIR/port_baseline.txt"
CURRENT="$STATE_DIR/current_ports.txt"

mkdir -p "$STATE_DIR"

if ! command -v ss >/dev/null 2>&1; then
    echo "Error: ss command not found."
    exit 1
fi

ss -H -lntu | awk '
{
    protocol = $1
    address = $5

    if (address ~ /:[0-9]+$/) {
        sub(/^.*:/, "", address)
        print protocol ":" address
    }
}' | sort -u > "$CURRENT"

echo "========================================"
echo "       PORT CHANGE DETECTOR"
echo "========================================"

if [ ! -f "$BASELINE" ]; then
    cp "$CURRENT" "$BASELINE"
    echo "Initial port baseline created."
    echo
    echo "Currently listening ports:"
    cat "$CURRENT"
    exit 0
fi

echo
echo "[+] Newly opened ports"
echo "----------------------------------------"

NEW=$(comm -13 "$BASELINE" "$CURRENT")

if [ -n "$NEW" ]; then
    echo "$NEW"
else
    echo "No new listening ports detected."
fi

echo
echo "[-] Closed ports"
echo "----------------------------------------"

CLOSED=$(comm -23 "$BASELINE" "$CURRENT")

if [ -n "$CLOSED" ]; then
    echo "$CLOSED"
else
    echo "No listening ports have closed."
fi

cp "$CURRENT" "$BASELINE"

echo
echo "========================================"
echo "       DETECTION COMPLETED"
echo "========================================"
