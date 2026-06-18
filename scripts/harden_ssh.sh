#!/bin/bash
#===============================================================================
# Script: harden_ssh.sh
# Desc  : Durcissement automatisé d'OpenSSH avec mécanisme de rollback automatique
#===============================================================================

set -euo pipefail

if [ "$EUID" -ne 0 ]; then
    echo "[ERREUR] Ce script doit être lancé en tant que root." >&2
    exit 1
fi

SSH_CONF="/etc/ssh/sshd_config"
DATE_SUFFIX=$(date "+%Y%m%d")
BACKUP="${SSH_CONF}.bak.${DATE_SUFFIX}"

# 20. Sauvegarde obligatoire
cp "$SSH_CONF" "$BACKUP"
echo "Sauvegarde de la configuration créée : $BACKUP"

# 21. Application des directives exigées par le sujet
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' "$SSH_CONF"
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' "$SSH_CONF"
sed -i 's/^#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' "$SSH_CONF"
sed -i 's/^#\?MaxAuthTries.*/MaxAuthTries 3/' "$SSH_CONF"
sed -i 's/^#\?LoginGraceTime.*/LoginGraceTime 20/' "$SSH_CONF"
sed -i 's/^#\?ClientAliveInterval.*/ClientAliveInterval 300/' "$SSH_CONF"
sed -i 's/^#\?ClientAliveCountMax.*/ClientAliveCountMax 2/' "$SSH_CONF"
sed -i 's/^#\?X11Forwarding.*/X11Forwarding no/' "$SSH_CONF"

# 22. Validation syntaxique sshd -t
if sshd -t; then
    echo "=== Configuration validée avec succès ! ==="
    echo "--- Différences appliquées : ---"
    diff "$BACKUP" "$SSH_CONF" || true
    echo "==========================================="
    echo "⚠️ ATTENTION : Conformément aux consignes, le service sshd N'A PAS été redémarré."
    echo "Veuillez exécuter manuellement : sudo systemctl restart ssh"
else
    echo "[ERREUR GRAVE] Syntaxe invalide détectée ! Rollback automatique en cours..." >&2
    cp "$BACKUP" "$SSH_CONF"
    exit 1
fi
