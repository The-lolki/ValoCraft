# VALOCRAFT

Jeu de tir tactique dans Minecraft. Version 1.3.0, pour Windows, et pour Linux en version d’essai.

## Installer sous Windows

1. Avoir **Minecraft: Java Edition**, installer **Minecraft Launcher** depuis le Microsoft Store et s'y connecter une fois.
2. **Fermer** Minecraft Launcher.
3. Télécharger **[VALOCRAFT-Installation.exe](https://github.com/The-lolki/ValoCraft/raw/main/VALOCRAFT-Installation.exe)**.
4. Ouvrir le fichier. Si Windows affiche un avertissement : **Informations complémentaires**, puis **Exécuter quand même**.
5. Ouvrir **VALOCRAFT**, cliquer sur **JOUER**, puis sur **Jouer** dans Minecraft Launcher, avec le profil **VALOCRAFT**.

Pour entrer sur le serveur, donne ton pseudo Minecraft à la personne qui t'a invité.

**Tu avais déjà la version 1.0.0 ?** Installe celle-ci de la même façon : elle remplace l'ancien launcher et garde tes réglages.

## Installer sous Linux (version d’essai)

Essayé sur Ubuntu 22.04. Prévu aussi pour les versions plus récentes, Linux Mint 21, Debian 12, Pop!_OS 22.04 et Fedora, mais pas encore essayé dessus. Il faut un processeur Intel ou AMD 64 bits et un compte qui possède **Minecraft: Java Edition**.

1. Ouvrir le **Terminal**, coller cette ligne, puis appuyer sur Entrée :

```
curl -fsSL https://github.com/The-lolki/ValoCraft/raw/main/install.sh | bash
```

2. Répondre aux questions s’il y en a : le script montre ce qui manque et demande avant de l’installer.
3. Ouvrir une fois **Minecraft Launcher** dans le menu des applications, s’y connecter, puis le fermer.
4. Ouvrir **VALOCRAFT** dans le menu des applications, cliquer sur **JOUER**, puis sur **Jouer** dans Minecraft Launcher, avec le profil **VALOCRAFT**.

Les mises à jour se font ensuite dans le launcher, comme sous Windows.

- Revenir à la version d’avant du launcher : `~/.local/bin/valocraft-precedent`
- Désinstaller, en gardant tes réglages : `~/.local/bin/valocraft-uninstall`

Si `curl` manque : `sudo apt install curl` (Ubuntu, Mint, Debian, Pop!_OS) ou `sudo dnf install curl` (Fedora).

## Avec Modrinth ou un autre launcher

Dans une instance **Fabric 1.21.1** avec Fabric API, mets **[tacfps-jeu-1.3.0.jar](https://github.com/The-lolki/ValoCraft/raw/main/tacfps-jeu-1.3.0.jar)** dans `mods` et enlève l'ancien `tacfps-jeu`.

## Quoi de neuf dans la 1.3.0

- **Maîtrise** : chaque agent gagne des niveaux quand tu joues avec lui. Tous les 5 niveaux, choisis 2 récompenses sur 4.
- **Présentation** : choisis la pose et l'arme de ton agent, en cliquant sur ta bannière dans Arsenal.
- **Touches** : plusieurs profils, à exporter ou importer en fichier `.txt`.
- **Armes** : nouveaux noms et 72 apparences refaites.
- **Entraînement** : pouvoirs sans limite et mode fantôme au stand de tir, en visitant une carte seul ou en partie privée.
- **Fumées** refaites, et on peut marcher en les plaçant sur la carte.
- **Menus** : Arsenal et Collection réunis, panneau Amis sur le côté, filtres dans Carrière.

## Dans la 1.1.1

- Les serveurs prennent les nouvelles versions tout seuls.

## Dans la 1.1.0

- Nouveau menu, nouvel Arsenal sur une page, nouveaux noms pour toutes les armes.
- Compétences des agents refaites, avec un aperçu avant de poser.
- Bandeau en haut de l'écran : vie, bouclier et ultime de chaque joueur.
- Pause et salon simplifiés, choix d'agent automatique.
- Nouveau launcher : il prévient quand une nouvelle version sort et l'installe en un clic.

Les versions 1.1.0, 1.1.1 et 1.3.0 jouent ensemble, mais mieux vaut avoir tous la dernière. La 1.0.0 ne peut plus rejoindre les autres : il faut la mettre à jour.

## Héberger ton propre serveur

Tout est expliqué ici : **[HEBERGER.md](HEBERGER.md)**.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.
