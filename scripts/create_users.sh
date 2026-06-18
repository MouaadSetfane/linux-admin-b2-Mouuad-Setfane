#!/usr/bin/env bash

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
   exit 1
fi

declare -A USERS
USERS=(
    ["alice"]="direction"
    ["bob"]="tech"
    ["charlie"]="compta"
)

for user in "${!USERS[@]}"; do
    group="${USERS[$user]}"
    
    if ! getent group "$group" >/dev/null; then
        groupadd "$group"
    fi

    if ! id "$user" >/dev/null 2>&1; then
        useradd -m -g "$group" -s /bin/bash "$user"
        echo "$user:TempPassword123!" | chpasswd
        passwd -e "$user"
    fi
done
