# Héberger un serveur VALOCRAFT

Ce guide est pour ceux qui veulent ouvrir **leur propre serveur**. Pour seulement jouer, lis le [README](README.md).

## Ce qu'il te faut

- Un hébergeur qui accepte **Minecraft 1.21.1 avec Fabric**, **Java 21** et l'envoi de tes propres fichiers `.jar`. Aternos ne convient pas.
- Une **console** pour écrire des commandes.
- [`tacfps-serveur-1.5.0.jar`](https://github.com/The-lolki/ValoCraft/raw/main/tacfps-serveur-1.5.0.jar).
- **Fabric API** 0.116.19 ou plus récent, pour Minecraft 1.21.1, sur [Modrinth](https://modrinth.com/mod/fabric-api/versions?g=1.21.1).

Ne mets pas `tacfps-jeu` ni `VALOCRAFT-Installation.exe` sur le serveur : ils sont pour les joueurs.

## Installer

1. Crée un serveur **Fabric 1.21.1**, sans le démarrer.
2. Envoie dans le dossier `mods` : `tacfps-serveur-1.5.0.jar` et le fichier Fabric API.
3. Démarre. Minecraft demande d'accepter son contrat (EULA) : lis-le, accepte-le dans le panneau, puis redémarre.
4. Attends `Arène 2 prête` dans la console. VALOCRAFT a créé son monde et ses réglages tout seul.

**Le serveur a déjà un monde ?** VALOCRAFT n'y touche pas et reste éteint. Écris `tacfps installer` dans la console, puis redémarre : il crée son propre monde à côté, et l'ancien reste dans son dossier.

## Mettre à jour un serveur déjà installé

1. Éteins le serveur avec `stop`.
2. Dans `mods`, supprime l'ancien `tacfps-serveur-….jar` et mets `tacfps-serveur-1.5.0.jar`.
3. Redémarre. Les réglages et la liste des joueurs restent.

Les joueurs doivent avoir la 1.1.0 ou une version plus récente.

**Il a déjà la 1.1.1 ?** Rien à faire : il prend les nouvelles versions tout seul. Pour une version plus ancienne, c'est la dernière fois à la main.

## Mises à jour automatiques

Au démarrage, puis toutes les six heures, le serveur regarde s'il existe une nouvelle version. Il la télécharge à côté de l'ancienne, sans gêner la partie, et la vérifie. **Quand tu arrêtes le serveur**, elle prend la place de l'ancienne et sert au démarrage suivant. Il ne s'arrête jamais tout seul pour cela.

| Commande | Effet |
| --- | --- |
| `tacfps status` | Dit où en sont les mises à jour, ou ce qui bloque |
| `tacfps maj` | Regarde tout de suite |
| `tacfps maj non` | Coupe les mises à jour |
| `tacfps maj oui` | Les rallume |

- Seul VALOCRAFT change. Si une version demande un autre Minecraft, Fabric ou Java, elle n'est pas installée et la console le dit.
- Le serveur doit avoir accès à Internet et le droit d'écrire dans `mods`. Sinon, remplace le fichier à la main.
- Un fichier en `.attente` dans `mods` est la version prête : laisse-le.
- **Revenir en arrière** : la version d'avant est dans `config/tacfps-mise-a-jour`, avec un nom en `.ancien`. Serveur éteint, mets `miseAJourAuto` sur `false` dans `config/tacfps-serveur-prive.json`, supprime le `tacfps-serveur-….jar` de `mods`, déplaces-y l'ancien et enlève `.ancien` de son nom.

## Ouvrir ton serveur à tout le monde

Une seule commande, à écrire une seule fois dans la console :

```
tacfps publier oui
```

Ton serveur devient public et entre dans la liste. **Personne n'a besoin de ton IP** : les joueurs le voient dans **Jouer**, puis **Serveurs**, le matchmaking peut les y envoyer, et leurs amis peuvent les y rejoindre en un clic.

Quelques secondes après, `tacfps status` dit si c'est fait, ou ce qui bloque. Le serveur s'en souvient après un redémarrage.

La liste est en ligne en permanence. Un joueur peut aussi entrer avec ton adresse, dans **Jouer**, puis **Autre serveur**.

## Choisir qui peut entrer

| Commande | Effet |
| --- | --- |
| `tacfps publier oui` | Public, et visible dans la liste |
| `tacfps publier non` | Sort de la liste, mais reste ouvert à ceux qui ont l'adresse |
| `tacfps acces prive` | Seulement les joueurs ajoutés avec `whitelist add Pseudo` |

N'utilise pas `whitelist off` : VALOCRAFT remet son propre réglage à chaque démarrage.

## Régler le serveur

Dans `config/tacfps-serveur-prive.json`. Redémarre après un changement.

| Réglage | Rôle |
| --- | --- |
| `nom` | Nom affiché dans le jeu |
| `carte` | `meridien`, `tokyo`, `givre` ou `temple` |
| `joueursParEquipe` | De 1 à 8. À peu de joueurs, mets 2 ou 3 |
| `matchsSimultanes` | 1 ou 2 matchs en même temps, pas plus |
| `miseAJourAuto` | `true` : prendre les nouvelles versions tout seul |
| `adressePublique` | À remplir si la liste n'arrive pas à joindre ton serveur, par exemple `1.2.3.4:25565` |

## Commandes utiles

| Commande | Effet |
| --- | --- |
| `tacfps status` | État du serveur et des matchs |
| `tacfps stop` | Arrête les matchs, sans éteindre le serveur |
| `ban Pseudo raison` | Fait sortir un joueur et l'empêche de revenir |
| `pardon Pseudo` | Annule le bannissement |
| `stop` | Enregistre et éteint le serveur |

## Si ça ne marche pas

| Problème | Solution |
| --- | --- |
| Le serveur ne démarre pas | Vérifie Java 21, Fabric 1.21.1 et la présence de Fabric API |
| Il parle de deux mods en conflit | Garde un seul fichier `tacfps` dans `mods` : le plus récent |
| `tacfps publier` est une commande inconnue | VALOCRAFT est éteint, sans doute à cause d'un monde déjà là : `tacfps installer`, puis redémarre |
| Un joueur est refusé pour la liste blanche | `whitelist add Pseudo`, ou `tacfps publier oui` |
| « version du mod incompatible » | Le joueur et le serveur doivent avoir une version compatible : mettez tous les deux la dernière |

## Sécurité

- Laisse `online-mode=true`. Sans lui, les comptes ne sont pas vérifiés et VALOCRAFT refuse tout le monde.
- Ne donne à personne `config/tacfps-serveur.key` : c'est l'identité de ton serveur.
- Ne donne pas l'accès à ton panneau d'hébergement. Les joueurs n'ont besoin que de l'adresse.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.
