#!/bin/bash
#===============================================================================
# Script: create_users.sh
# Auteur: Mouuad Setfane
# Date  : 2026-06-18
# Desc  : Création automatisée des comptes équipe dev et répertoire projet
# Usage : sudo ./scripts/create_users.sh
#===============================================================================

set -euo pipefail

# Vérification root
if [ "$EUID" -ne 0 ]; then
    echo "[ERREUR] Ce script doit être lancé en tant que root." >&2
    exit 1
fi

echo "=== Début de la Mission 2 : Gestion des utilisateurs ==="

# Variables
GRP_DEV="devteam"
GID_DEV=3001
GRP_OPS="ops"
GID_OPS=3002
DIR_PROJET="/opt/devproject"

# 1. Création des groupes (Idempotent)
if ! getent group "$GRP_DEV" >/dev/null; then
    groupadd -g "$GID_DEV" "$GRP_DEV"
    echo "Groupe $GRP_DEV créé."
fi
if ! getent group "$GRP_OPS" >/dev/null; then
    groupadd -g "$GID_OPS" "$GRP_OPS"
    echo "Groupe $GRP_OPS créé."
fi

# 2. Création des utilisateurs (Idempotent)
# Alice
if ! id "alice" >/dev/null 2>&1; then
    useradd -m -u 2001 -g "$GRP_DEV" -G "$GRP_OPS" -s /bin/bash -c "Alice - DevTeam" alice
    echo "alice:alice123!" | chpasswd
    chage -d 0 alice
    echo "Utilisateur alice créé."
fi

# Bob
if ! id "bob" >/dev/null 2>&1; then
    useradd -m -u 2002 -g "$GRP_DEV" -s /bin/bash -c "Bob - DevTeam" bob
    echo "bob:bob123!" | chpasswd
    chage -d 0 bob
    echo "Utilisateur bob créé."
fi

# Charlie
if ! id "charlie" >/dev/null 2>&1; then
    useradd -m -u 2003 -g "$GRP_OPS" -s /bin/bash -c "Charlie - Ops" charlie
    echo "charlie:charlie123!" | chpasswd
    chage -d 0 charlie
    echo "Utilisateur charlie créé."
fi

# 6. Création du répertoire /opt/devproject/
mkdir -p "$DIR_PROJET"
chown root:"$GRP_DEV" "$DIR_PROJET"
chmod 770 "$DIR_PROJET"
echo "Répertoire $DIR_PROJET configuré."

# 7. Récapitulatif
echo -e "\n=== RÉCAPITULATIF ==="
id alice
id bob
id charlie
ls -ld "$DIR_PROJET"
