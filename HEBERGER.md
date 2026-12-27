# Héberger un serveur TacFPS

Ce guide est pour ceux qui veulent ouvrir **leur propre serveur**. Pour seulement jouer, lis le [README](README.md).

## Ce qu'il te faut

- Un hébergeur qui accepte **Minecraft 1.21.1 avec Fabric**, **Java 21** et l'envoi de tes propres fichiers `.jar`. Aternos ne convient pas.
- Une **console** pour écrire des commandes.
- [`tacfps-serveur-1.0.0.jar`](tacfps-serveur-1.0.0.jar) : clique dessus, puis sur le bouton de téléchargement à droite (**Download raw file**).
- **Fabric API** pour Minecraft 1.21.1, sur [Modrinth](https://modrinth.com/mod/fabric-api/versions?g=1.21.1).

Ne mets pas `tacfps-jeu` ni `TacFPS-Installation.exe` sur le serveur : ils sont pour les joueurs.

## Installer

1. Crée un serveur **Fabric 1.21.1**, sans le démarrer.
2. Envoie dans le dossier `mods` : `tacfps-serveur-1.0.0.jar` et le fichier Fabric API.
3. Démarre. Minecraft demande d'accepter son contrat (EULA) : lis-le, accepte-le dans le panneau, puis redémarre.
4. Attends `Arène 2 prête` dans la console. TacFPS a créé son monde et ses réglages tout seul.

**Le serveur a déjà un monde ?** TacFPS n'y touche pas et reste éteint. Écris `tacfps installer` dans la console, puis redémarre : il crée son propre monde à côté, et l'ancien reste dans son dossier.

## Choisir qui peut entrer

Au départ, le serveur est **privé**. À écrire une seule fois dans la console, le serveur s'en souvient :

| Commande | Qui entre |
| --- | --- |
| `tacfps acces public` | Tout joueur qui a un vrai compte Minecraft, sauf les bannis |
| `tacfps acces prive` | Seulement les joueurs ajoutés avec `whitelist add Pseudo` |

N'utilise pas `whitelist off` : TacFPS remet son propre réglage à chaque démarrage.

## Faire venir des joueurs

**Avec ton adresse.** Donne l'adresse du serveur, par exemple `1.2.3.4:25565`. Dans TacFPS, le joueur ouvre **Jouer**, puis **Autre serveur**, et la colle. Si le bouton s'appelle **Serveurs**, il l'ouvre et choisit **Par adresse**.

**Avec la liste des serveurs.** Tout le monde peut alors te trouver, et le matchmaking peut t'envoyer des joueurs :

1. `tacfps acces public`
2. `tacfps publier oui`
3. Quelques secondes après, `tacfps status` dit si c'est fait, ou ce qui bloque.

La liste est tenue par le serveur principal de TacFPS. Elle marche seulement quand ce serveur est allumé et que sa liste est ouverte. Sinon, utilise l'adresse.

Pour sortir de la liste : `tacfps publier non`.

## Régler le serveur

Dans `config/tacfps-serveur-prive.json`. Redémarre après un changement.

| Réglage | Rôle |
| --- | --- |
| `nom` | Nom affiché dans le jeu |
| `carte` | `meridien`, `tokyo`, `givre` ou `temple` |
| `joueursParEquipe` | De 1 à 8. À peu de joueurs, mets 2 ou 3 |
| `matchsSimultanes` | 1 ou 2 matchs en même temps, pas plus |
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
| Il parle de deux mods en conflit | Supprime l'ancien `tacfps-fabric-1.0.0.jar` |
| `tacfps acces` est une commande inconnue | TacFPS est éteint, sans doute à cause d'un monde déjà là : `tacfps installer`, puis redémarre |
| Un joueur est refusé pour la liste blanche | `whitelist add Pseudo`, ou `tacfps acces public` |
| « version du mod incompatible » | Le joueur et le serveur doivent avoir une version compatible : mettez tous les deux la dernière |

## Sécurité

- Laisse `online-mode=true`. Sans lui, les comptes ne sont pas vérifiés et TacFPS refuse tout le monde.
- Ne donne à personne `config/tacfps-serveur.key` : c'est l'identité de ton serveur.
- Ne donne pas l'accès à ton panneau d'hébergement. Les joueurs n'ont besoin que de l'adresse.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.
