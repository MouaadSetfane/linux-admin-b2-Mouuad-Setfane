#!/usr/bin/env bash

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
   exit 1
fi

TARGET_DIR="/srv/projet_collab"

mkdir -p "$TARGET_DIR"
chown root:tech "$TARGET_DIR"
chmod 770 "$TARGET_DIR"
chmod g+s "$TARGET_DIR"

if command -v setfacl >/dev/null 2>&1; then
    setfacl -m g:direction:rwx "$TARGET_DIR"
    setfacl -d -m g:direction:rwx "$TARGET_DIR"
else
    exit 1
fi
