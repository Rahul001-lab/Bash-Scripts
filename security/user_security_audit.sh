#!/bin/bash

set -u

echo "========================================"
echo "       USER SECURITY AUDITOR"
echo "========================================"

echo
echo "[1] Accounts with UID 0"
echo "----------------------------------------"

awk -F: '$3 == 0 {print "User: "$1" | UID: "$3" | Shell: "$7}' /etc/passwd

echo
echo "[2] Accounts with interactive shells"
echo "----------------------------------------"

awk -F: '$7 !~ /(nologin|false)$/ && $7 != "" {print $1" - "$7}' /etc/passwd

echo
echo "[3] Accounts with non-interactive shells"
echo "----------------------------------------"

awk -F: '$7 ~ /(nologin|false)$/ {print $1" - "$7}' /etc/passwd

echo
echo "[4] Accounts with empty password fields"
echo "----------------------------------------"

if [ -r /etc/shadow ]; then
    awk -F: '$2 == "" {print "WARNING: "$1" has an empty password field"}' /etc/shadow
else
    echo "Cannot read /etc/shadow. Try running with sudo."
fi

echo
echo "[5] Duplicate UIDs"
echo "----------------------------------------"

awk -F: '{print $3}' /etc/passwd | sort | uniq -d | while read -r UID_NUM; do
    awk -F: -v uid="$UID_NUM" '$3 == uid {print $1" - UID: "$3}' /etc/passwd
done

echo
echo "========================================"
echo "         AUDIT COMPLETED"
echo "========================================"
```
