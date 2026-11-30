```bash
#!/bin/bash

# SSH Configuration Auditor
# Checks common SSH server security settings.

set -u

CONFIG="/etc/ssh/sshd_config"

echo "========================================"
echo "        SSH CONFIGURATION AUDITOR"
echo "========================================"

if [ ! -f "$CONFIG" ]; then
    echo "SSH configuration file not found:"
    echo "$CONFIG"
    exit 1
fi

check_setting() {
    SETTING="$1"
    RECOMMENDED="$2"

    VALUE=$(grep -Ei "^[[:space:]]*${SETTING}[[:space:]]+" "$CONFIG" \
        | tail -n 1 | awk '{print $2}')

    if [ -z "$VALUE" ]; then
        VALUE="Default/Not explicitly configured"
    fi

    echo "$SETTING"
    echo "Current: $VALUE"
    echo "Recommended: $RECOMMENDED"
    echo
}

check_setting "PermitRootLogin" "no"
check_setting "PasswordAuthentication" "no (when key authentication is configured)"
check_setting "PermitEmptyPasswords" "no"
check_setting "X11Forwarding" "no (if not required)"
check_setting "AllowTcpForwarding" "no (if not required)"

echo "========================================"
echo "         AUDIT COMPLETED"
echo "========================================"
``` id="y8a2qs"

