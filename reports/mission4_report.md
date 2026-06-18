# Rapport de Validation — Mission 4 : Service de Surveillance

## Description des actions
Création et intégration d'un script d'analyse comportementale de logs rattaché à un démon persistant géré par l'initialisateur systemd du système d'exploitation.

## Commandes de vérification exécutées
```bash
sudo systemctl status logwatcher


● logwatcher.service - Service de Surveillance des Echecs d'Authentification
     Loaded: loaded (/etc/systemd/system/logwatcher.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2026-06-18 12:28:57 CEST; 14s ago
   Main PID: 54491 (bash)
      Tasks: 3 (limit: 2246)
     Memory: 808.0K
     CGroup: /system.slice/logwatcher.service
             ├─54491 bash /usr/local/bin/logwatcher.sh
             ├─54493 tail -Fn 0 /var/log/auth.log
             └─54494 bash /usr/local/bin/logwatcher.sh

juin 18 12:28:57 esgi-VirtualBox systemd[1]: Started Service de Surveillance des Echecs d'Authentification.

