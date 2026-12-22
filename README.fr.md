# Porthole

> [English version](README.md)

Une app Mac native pour suivre les conteneurs et journaux d’un serveur Docker en SSH. Conçue pour remplacer Dozzle sur un serveur Unraid, avec le visualiseur de journaux partagé par mes autres apps Mac ([LogKit](https://github.com/matguitarist/LogKit)). Rien n’est installé sur le serveur : Porthole y exécute simplement la commande `docker` via `ssh`.

**[Télécharger Porthole](https://github.com/matguitarist/Porthole/releases/latest/download/Porthole.dmg)** · macOS 26 ou plus récent, en français et en anglais.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/overview-dark.webp">
  <img src="docs/screenshots/overview-light.webp" alt="Tableau de bord Aperçu de Porthole affichant le processeur, la mémoire, le stockage, la grappe Unraid et les alertes des conteneurs">
</picture>

## Ce qu’il fait

- **Conteneurs :** chaque conteneur avec son icône, son état de santé, son CPU et sa mémoire. Démarrez, arrêtez (après confirmation) et redémarrez un conteneur, ou ouvrez sa page web depuis le modèle Unraid.
- **Journaux :** en direct, avec détection des niveaux dans la plupart des formats (`INF`, `[Warning]`, JSON, logfmt, journaux d’accès, traces d’erreur), filtres, recherche et repliement des répétitions. Une pile Compose se lit comme un seul journal chronologique.
- **Diagnostics Docker :** signale un plantage avec le sens de son code de sortie, un contrôle de santé en échec avec sa dernière sortie ou une boucle de redémarrage.
- **Aperçu (`⌘0`) :** charge et disques du serveur, éléments à vérifier, démarrages, plantages et changements d’état des dernières 24 heures, et graphique des avertissements et erreurs par conteneur.
- **Alertes :** sur le Mac et sur votre téléphone via Gotify (envoyé depuis le serveur) lorsqu’un conteneur plante, manque de mémoire, devient défaillant, redémarre en boucle ou journalise de nouvelles erreurs.
- **Ignorer le bruit connu :** sélectionnez une ligne et choisissez *Ignorer les messages semblables*. Les lignes restent estompées et ne comptent plus comme des problèmes.
- **Vider les journaux sur le serveur** pour un conteneur ou pour tous afin de repartir à zéro.
- **Icône dans la barre des menus** affichant l’état du serveur ; activée, Porthole continue de surveiller après la fermeture de la fenêtre.
- **Mises à jour** via Sparkle depuis les versions publiées ici.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/logs-dark.webp">
  <img src="docs/screenshots/logs-light.webp" alt="Visualiseur de journaux en direct de Porthole avec filtres par niveau, recherche et badges de problèmes">
</picture>

## Configuration

1. Téléchargez [Porthole.dmg](https://github.com/matguitarist/Porthole/releases/latest/download/Porthole.dmg) (ou consultez les [versions](https://github.com/matguitarist/Porthole/releases/latest)) et glissez **Porthole** dans Applications.
2. Vérifiez que `ssh <adresse> docker ps` fonctionne dans le Terminal avec une clé (sans mot de passe).
3. Dans Réglages › Serveur, saisissez l’adresse SSH (`root@192.168.1.10` ou un `Host` de `~/.ssh/config`) et le fichier de clé, puis cliquez sur Tester la connexion.

## L’agent : accéder au serveur de partout

`agent/` est un petit serveur Rust (`axum` et `bollard`) qui tourne sur le serveur Docker dans un conteneur de 4 Mo. Il sert une page web avec l’aperçu et les journaux en direct (sur téléphone aussi) ainsi qu’une API HTTP.

```sh
agent/deploy.sh                        # compile pour linux/amd64, copie en SSH et démarre « porthole-agent » sur le port 7080
PORTHOLE_ACTIONS=1 agent/deploy.sh     # autorise aussi Démarrer, Arrêter et Redémarrer depuis la page
```

Consultez la [version anglaise](README.md) pour la personnalisation des icônes (`/boot/config/plugins/porthole/icons.json`) et la liste des points d’API.

## Compiler

```sh
./build.sh --open                      # compile, signe et installe ~/Applications/Porthole.app, puis l’ouvre
swift test --skip Live                 # tests unitaires
tools/selftest.sh                      # tests intégrés sur données d’exemple
tools/snap.sh                          # captures claires et sombres (APP_LANGUAGE=fr pour le français)
tools/l10n-check.sh                    # vérifie toutes les traductions françaises
(cd agent && cargo test)               # tests de l’agent Rust
```
