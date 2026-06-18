# Rapport de Validation — Mission 5 : Sécurisation SSH et Pare-feu

## Description des actions
Durcissement de la surface d'attaque réseau de l'infrastructure par translation du port d'écoute SSH standard, coupure des privilèges d'accès distants de l'entité root et mise sous cloche restrictive des flux via le filtrage Netfilter (UFW).

## Commandes de vérification exécutées
```bash
sudo ufw status verbose


État : actif
Journalisation : on (low)
Par défaut : deny (incoming), allow (outgoing), disabled (routed)
Nouveaux profils : skip

Vers                       Action      De
----                       ------      --
2222/tcp                   ALLOW IN    Anywhere                  
2222/tcp (v6)              ALLOW IN    Anywhere (v6)             


sudo ss -tulpn | grep 2222


tcp     LISTEN   0        128              0.0.0.0:2222           0.0.0.0:*      users:(("sshd",pid=56020,fd=3))                                                
tcp     LISTEN   0        128                 [::]:2222              [::]:*      users:(("sshd",pid=56020,fd=4))  
