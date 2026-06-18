#!/bin/bash
#===============================================================================
# Script: logwatcher.sh
# Desc  : Surveillance active en boucle infinie des échecs d'authentification SSH
#===============================================================================

mkdir -p /var/log/logwatcher
LOG_FILE='/var/log/logwatcher/activity.log'
INTERVAL=30
SEUIL=5

# Récupération initiale du nombre de lignes pour traiter uniquement les nouveautés
LAST_LINE_COUNT=$(wc -l < /var/log/auth.log 2>/dev/null || echo 0)

while true; do
    CURRENT_LINE_COUNT=$(wc -l < /var/log/auth.log 2>/dev/null || echo 0)
    LINES_TO_CHECK=$((CURRENT_LINE_COUNT - LAST_LINE_COUNT))

    NEW_FAILED=0
    if [ "$LINES_TO_CHECK" -gt 0 ]; then
        # Compte les occurrences d'échec spécifiques demandées dans le PDF
        NEW_FAILED=$(tail -n "$LINES_TO_CHECK" /var/log/auth.log | grep -c -E 'Failed password|Invalid user' || echo 0)
    fi

    TIMESTAMP=$(date "+%H:%M:%S")
    DATE_LOG=$(date "+%Y-%m-%d %H:%M:%S")

    # Écriture dans le fichier de log rotatif demandé
    echo "[$DATE_LOG] Tentatives: $NEW_FAILED" >> "$LOG_FILE"

    # Envoi vers journald (StandardError redirigé vers le journal systemd)
    echo "[LOGWATCHER] $NEW_FAILED tentative(s) SSH échouée(s) détectée(s) $TIMESTAMP" >&2

    # Détection du pic critique (supérieur au seuil de 5)
    if [ "$NEW_FAILED" -gt "$SEUIL" ]; then
        echo "[LOGWATCHER] [ALERTE] Pic d'activité suspect: $NEW_FAILED tentatives." >&2
    fi

    LAST_LINE_COUNT=$CURRENT_LINE_COUNT
    sleep $INTERVAL
done
