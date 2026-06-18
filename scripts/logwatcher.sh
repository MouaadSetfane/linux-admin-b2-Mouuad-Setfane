#!/usr/bin/env bash

set -euo pipefail

LOG_FILE="/var/log/auth.log"
ALERT_LOG="/var/log/logwatcher_alerts.log"

touch "$ALERT_LOG"

tail -Fn 0 "$LOG_FILE" | while read -r line; do
    if echo "$line" | grep -E "Failed password|authentication failure" > /dev/null; then
        TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
        echo "⚠️ [$TIMESTAMP] ALERTE SÉCURITÉ : Tentative d'accès échouée détectée !" >> "$ALERT_LOG"
        echo "Détail : $line" >> "$ALERT_LOG"
    fi
done
