#!/bin/bash
#===============================================================================
# Script: setup_project.sh
# Auteur: Mouuad Setfane
# Date  : 2026-06-18
# Desc  : Configuration de la structure de fichiers partagée, SGID et ACLs
# Usage : sudo ./scripts/setup_project.sh
#===============================================================================

set -euo pipefail

if [ "$EUID" -ne 0 ]; then
    echo "[ERREUR] Ce script doit être lancé en tant que root." >&2
    exit 1
fi

BASE_DIR="/srv/devproject"

echo "=== Début de la Mission 3 : Système de fichiers ==="

# 8. Création arborescence
mkdir -p "$BASE_DIR"/{src,docs,releases,logs}

# 9. Permissions POSIX de base
chown root:devteam "$BASE_DIR/src" "$BASE_DIR/docs" "$BASE_DIR/releases"
chown root:root "$BASE_DIR/logs"

chmod 770 "$BASE_DIR/src" "$BASE_DIR/docs"
chmod 750 "$BASE_DIR/releases"
chmod 700 "$BASE_DIR/logs"

# 10 & 11. Application Sticky Bit (1) et SGID (2) -> Séquence 3770
chmod 3770 "$BASE_DIR/src"
chmod 3770 "$BASE_DIR/docs"

# 12. Application de l'ACL pour Charlie sur docs/
if command -v setfacl >/dev/null 2>&1; then
    setfacl -m u:charlie:r-x "$BASE_DIR/docs"
else
    echo "[ERREUR] L'outil setfacl n'est pas installé." >&2
    exit 1
fi

# 13. Création des fichiers de test
touch "$BASE_DIR/src/main.c"
touch "$BASE_DIR/docs/ARCHITECTURE.md"
touch "$BASE_DIR/releases/v1.0.tar.gz"

echo "=== RÉCAPITULATIF MISSION 3 ==="
ls -laR "$BASE_DIR"
echo -e "\n=== ACL SUR DOCS ==="
getfacl "$BASE_DIR/docs"
