# Rapport de Validation — Mission 3 : Droits d'accès et ACLs

## Description des actions
Mise en place d'un espace collaboratif partagé sécurisé. Configuration du droit SGID pour l'héritage systématique du groupe propriétaire sur les nouvelles créations et injection d'ACLs POSIX pour permettre les accès inter-services.

## Commandes de vérification exécutées
```bash
ls -ld /srv/projet_collab
getfacl /srv/projet_collab


getfacl : suppression du premier « / » des noms de chemins absolus
# file: srv/projet_collab
# owner: root
# group: tech
# flags: -s-
user::rwx
group::rwx
group:direction:rwx
mask::rwx
other::---
default:user::rwx
default:group::rwx
default:group:direction:rwx
default:mask::rwx
default:other::---

