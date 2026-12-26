#!/bin/bash

# Login Activity Monitor
# Displays Linux login and authentication activity.

set -u

echo "========================================"
echo "        LOGIN ACTIVITY MONITOR"
echo "========================================"

echo
echo "[1] Currently Logged-in Users"
echo "----------------------------------------"

who

echo
echo "[2] Recent Login History"
echo "----------------------------------------"

if command -v last >/dev/null 2>&1; then
    last -n 10
else
    echo "Login history command unavailable."
fi

echo
echo "[3] Failed Login Attempts"
echo "----------------------------------------"

if command -v lastb >/dev/null 2>&1; then
    if sudo -n true 2>/dev/null; then
        sudo lastb -n 10
    else
        echo "Run with sudo to view failed login records:"
        echo "sudo $0"
    fi
else
    echo "Failed login history command unavailable."
fi

echo
echo "[4] Last Login Information"
echo "----------------------------------------"

if command -v lastlog >/dev/null 2>&1; then
    lastlog
else
    echo "lastlog command unavailable."
fi

echo
echo "========================================"
echo "         MONITORING COMPLETED"
echo "========================================"
