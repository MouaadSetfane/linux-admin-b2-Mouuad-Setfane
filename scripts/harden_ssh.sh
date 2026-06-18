#!/usr/bin/env bash

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
   exit 1
fi

SSH_CONF="/etc/ssh/sshd_config"
SSH_PORT=2222

cp "$SSH_CONF" "${SSH_CONF}.bak"

sed -i 's/^#Port 22/Port '"$SSH_PORT"'/' "$SSH_CONF" || echo "Port $SSH_PORT" >> "$SSH_CONF"
sed -i 's/^#PermitRootLogin.*/PermitRootLogin no/' "$SSH_CONF" || sed -i 's/^PermitRootLogin.*/PermitRootLogin no/' "$SSH_CONF"

if command -v ufw >/dev/null 2>&1; then
    ufw default deny incoming
    ufw default allow outgoing
    ufw allow "$SSH_PORT"/tcp
    ufw --force enable
fi

systemctl restart sshd
