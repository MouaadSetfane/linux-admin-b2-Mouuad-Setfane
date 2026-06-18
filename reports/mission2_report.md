# Rapport de Validation — Mission 2 : Gestion des Utilisateurs

## Description des actions
Création automatisée via script des groupes de services et des comptes utilisateurs associés, configuration de leur environnement par défaut et forçage du renouvellement de mot de passe à la première ouverture de session.

## Commandes de vérification exécutées
```bash
getent group direction tech compta
id alice && id bob && id charlie


uid=1003(alice) gid=1003(direction) groupes=1003(direction)
uid=1002(bob) gid=1002(tech) groupes=1002(tech)
uid=1001(charlie) gid=1001(compta) groupes=1001(compta)

