# VALOCRAFT

Jeu de tir tactique dans Minecraft. Version 1.5.0, pour Windows, et pour Linux en version d’essai.

Tous les fichiers sont aussi dans les **[Releases](https://github.com/The-lolki/ValoCraft/releases/latest)**.

## Installer sous Windows

Il faut un compte Microsoft qui possède **Minecraft: Java Edition**.

1. Télécharger **[VALOCRAFT-Installation.exe](https://github.com/The-lolki/ValoCraft/raw/main/VALOCRAFT-Installation.exe)**.
2. Ouvrir le fichier. Si Windows affiche un avertissement : **Informations complémentaires**, puis **Exécuter quand même**.
3. Ouvrir **VALOCRAFT**, cliquer sur **Installer**, puis sur **JOUER**.
4. La première fois, une fenêtre de Prism Launcher s'ouvre : **Ajouter un compte Microsoft** (*Add Microsoft account*), se connecter, puis **Terminer** (*Finish*). Minecraft se télécharge (environ 1 Go) et le jeu démarre.

Ensuite, **JOUER** lance le jeu directement. Si ça bloque : paramètres de VALOCRAFT, **Passer par le launcher Minecraft**.

Pour entrer sur le serveur, donne ton pseudo Minecraft à la personne qui t'a invité.

**Tu avais déjà la version 1.0.0 ?** Installe celle-ci de la même façon : elle remplace l'ancien launcher et garde tes réglages.

## Installer sous Linux (version d’essai)

Essayé sur Ubuntu 22.04. Prévu aussi pour les versions plus récentes, Linux Mint 21, Debian 12, Pop!_OS 22.04 et Fedora, mais pas encore essayé dessus. Il faut un processeur Intel ou AMD 64 bits et un compte qui possède **Minecraft: Java Edition**.

1. Ouvrir le **Terminal**, coller cette ligne, puis appuyer sur Entrée :

```
curl -fsSL https://github.com/The-lolki/ValoCraft/raw/main/install.sh | bash
```

2. Répondre aux questions s’il y en a : le script montre ce qui manque et demande avant de l’installer.
3. Ouvrir **VALOCRAFT** dans le menu des applications, cliquer sur **Installer**, puis sur **JOUER**.
4. La première fois, se connecter avec son compte Microsoft dans la fenêtre de Prism Launcher, comme sous Windows.

Les mises à jour se font ensuite dans le launcher, comme sous Windows.

- Revenir à la version d’avant du launcher : `~/.local/bin/valocraft-precedent`
- Désinstaller, en gardant tes réglages : `~/.local/bin/valocraft-uninstall`

Si `curl` manque : `sudo apt install curl` (Ubuntu, Mint, Debian, Pop!_OS) ou `sudo dnf install curl` (Fedora).

## Avec Modrinth ou un autre launcher

Dans une instance **Fabric 1.21.1** avec Fabric API, mets **[tacfps-jeu-1.5.0.jar](https://github.com/The-lolki/ValoCraft/raw/main/tacfps-jeu-1.5.0.jar)** dans `mods` et enlève l'ancien `tacfps-jeu`.

## Quoi de neuf dans la 1.5.0

- **Dix nouvelles apparences d'armes**, avec leurs gestes, leurs sons et leurs effets d'élimination :
  - Nymphéa : ROGUE, INFERNO, CYPHER, DEADEYE
  - Ressac : ROGUE, ECLIPSE, DEADEYE
  - Nadir : SENTINEL
  - Moisson : VIPER, ECLIPSE
- **Sept anciennes collections** d'apparences sont retirées.
- **Mets ton jeu à jour** : un serveur en 1.5.0 n'accepte pas les jeux plus anciens. Un jeu en 1.5.0 peut aller sur un serveur en 1.4.0, mais sans les nouvelles apparences.

## Dans la 1.4.0

- **Cheats en partie privée** : la personne qui crée la partie coche **Activer les cheats**, puis choisit dans le menu Échap : fantôme, argent, munitions ou pouvoirs sans limite, changement d'agent.
- **Pause** et commandes de manche, dans le même menu. La pause arrête aussi le Noyau.
- **Ennemi révélé** : sa silhouette entière se voit en rouge à travers les murs.
- **Tirs** : une balle peut toucher plusieurs adversaires alignés, avec un peu moins de force à chaque fois.
- **Aveuglement** : les fumées au loin ne se voient plus. La vue à la troisième personne est retirée.
- **Report** : dans les paramètres du jeu, signale un bug ou propose une idée. Ton pseudo et la version partent avec ; les infos de ton PC seulement si la case reste cochée.

## Dans la 1.3.2

- Le jeu ne dit plus « Serveur éteint » pour les amis et les parties ouvertes quand le serveur est allumé.
- Si le serveur change d'adresse, le jeu le retrouve tout seul.

## Dans le launcher 1.3.1

- Le jeu se lance directement depuis VALOCRAFT : plus besoin d'ouvrir le launcher de Minecraft. C'est [Prism Launcher](https://prismlauncher.org), un projet libre et indépendant de VALOCRAFT, qui connecte le compte et démarre Minecraft en arrière-plan.

## Dans la 1.3.0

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

Mieux vaut avoir tous la dernière version : le jeu et le serveur vont ensemble.

## Héberger ton propre serveur

Tout est expliqué ici : **[HEBERGER.md](HEBERGER.md)**.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.
