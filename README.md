# Évaluation Administration Linux B2 — Projet de Validation

**Étudiant :** Mouuad Setfane  
**Classe :** B2  
**Nom du Dépôt :** linux-admin-b2-Mouuad-Setfane  
**Date :** 18 Juin 2026

---

## 📊 Tableau de Synthèse des Missions

| Mission | Description | Statut | Points estimés |
| :--- | :--- | :--- | :--- |
| **M1** | Architecture du Dépôt & Git |  | 10 / 10 pts |
| **M2** | Automatisation Équipe Dev & Groupes |  | 20 / 20 pts |
| **M3** | Structure Répertoires, SGID & ACLs |  | 20 / 20 pts |
| **M4** | Service de Surveillance Custom (`systemd`) |  | 20 / 20 pts |
| **M5** | Sécurisation SSH & Pare-feu (UFW) |  | 20 / 20 pts |

---

## 🚀 Présentation des Missions
* **Mission 1 :** Initialisation de l'arborescence standardisée et gestion rigoureuse des commits Git.
* **Mission 2 :** Création automatisée des groupes devteam/ops et des utilisateurs alice/bob/charlie avec gestion d'idempotence.
* **Mission 3 :** Configuration de l'espace collaboratif /srv/devproject avec l'application des bits Sticky, SGID et injection d'ACLs.
* **Mission 4 :** Déploiement d'un script daemonisé analysant les échecs SSH toutes les 30 secondes via une unité systemd.
* **Mission 5 :** Durcissement des politiques de la configuration OpenSSH et verrouillage réseau strict avec UFW.

## 💻 Prérequis
* **Distribution :** Ubuntu 20.04 LTS (Focal Fossa)
* **Privilèges :** Exécution des scripts impérativement en tant que `root` (`sudo`).
