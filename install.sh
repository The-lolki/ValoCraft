#!/usr/bin/env bash
# Installe le launcher VALOCRAFT sous Linux, pour ce compte seulement, sans droits d'administrateur.
#
#   curl -fsSL https://github.com/The-lolki/ValoCraft/raw/main/install.sh | bash
#
# Options (bash install.sh …) :
#   --fichier F   prendre ce VALOCRAFT-x86_64.AppImage au lieu de le télécharger
#   --apres N     attendre la fin du processus N, puis ouvrir VALOCRAFT : c'est ainsi que le launcher se met à jour
#   --oui         répondre oui aux questions
#
# Ce qui est posé :
#   ~/.local/share/valocraft/          le launcher (versions/, actuel, precedent)
#   ~/.local/bin/valocraft*            ouvrir, revenir à la version d'avant, désinstaller
#   ~/.local/share/applications, icons le raccourci et l'icône
# Le jeu et les réglages du joueur sont ailleurs (~/.local/share/com.ulysse.tacfps) : ce script n'y touche jamais.
#
# Tout est dans des fonctions, appelées à la dernière ligne : un téléchargement coupé n'exécute rien.
set -euo pipefail

PAGE="${VALOCRAFT_PAGE:-https://github.com/The-lolki/ValoCraft/raw/main/}"
# Clé publique de l'auteur, la même que dans launcher/publication.json : elle vérifie la liste des versions.
CLE="${VALOCRAFT_CLE:-n/6UpkT8Kd/ZwviBXY8DJ+J/K9pEvintMg65W9JCgdA=}"
IMAGE=VALOCRAFT-x86_64.AppImage
APPLI=com.ulysse.tacfps
DONNEES="${XDG_DATA_HOME:-$HOME/.local/share}"
BASE="$DONNEES/valocraft"
BIN="$HOME/.local/bin"
TMP=""

fr() { case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in fr*) return 0 ;; *) return 1 ;; esac; }
t() { if fr; then printf '%s\n' "$1"; else printf '%s\n' "$2"; fi; }
etape() { printf '\n\033[1m• %s\033[0m\n' "$(t "$1" "$2")"; }
stop() { printf '\n\033[31m%s\033[0m\n' "$(t "$1" "$2")" >&2; exit 1; }
menage() { if [ -n "$TMP" ]; then rm -rf -- "$TMP"; fi; }

# Question oui/non posée au clavier, même quand le script arrive par « curl | bash ». Sans clavier : non.
demande() {
    [ "$OUI" = 1 ] && return 0
    { : < /dev/tty; } 2>/dev/null || return 1
    local r
    printf '%s ' "$(t "$1 [o/N]" "$2 [y/N]")" > /dev/tty
    read -r r < /dev/tty || return 1
    case "$r" in [oOyY]*) return 0 ;; *) return 1 ;; esac
}

prends() { curl -fL --retry 3 --connect-timeout 20 "$@"; }

systeme() {
    [ "$(uname -s)" = Linux ] || stop "Ce script est pour Linux." "This script is for Linux."
    [ "$(id -u)" != 0 ] || [ "${VALOCRAFT_ROOT:-}" = 1 ] || stop "Lance cette commande sans sudo : VALOCRAFT s'installe pour ton compte." "Run this command without sudo: VALOCRAFT installs for your account."
    [ "$(uname -m)" = x86_64 ] || stop "VALOCRAFT demande un processeur 64 bits Intel ou AMD (ici : $(uname -m))." "VALOCRAFT needs a 64-bit Intel or AMD processor (this one: $(uname -m))."
    NOM=Linux; FAMILLE=""
    if [ -r /etc/os-release ]; then
        NOM="$(. /etc/os-release; echo "${PRETTY_NAME:-Linux}")"
        FAMILLE="$(. /etc/os-release; echo "${ID:-} ${ID_LIKE:-}")"
    fi
    etape "Système : $NOM" "System: $NOM"
    local glibc outil
    glibc="$(getconf GNU_LIBC_VERSION 2>/dev/null | awk '{print $2}' || true)"
    if [ -z "$glibc" ] || [ "$(printf '2.35\n%s\n' "$glibc" | sort -V | head -n1)" != 2.35 ]; then
        stop "Cette version de Linux est trop ancienne ou trop différente. Il faut au moins Ubuntu 22.04, Linux Mint 21, Debian 12, Pop!_OS 22.04 ou une Fedora récente." \
             "This Linux version is too old or too different. You need at least Ubuntu 22.04, Linux Mint 21, Debian 12, Pop!_OS 22.04 or a recent Fedora."
    fi
    for outil in curl sha256sum awk sed base64; do
        command -v "$outil" >/dev/null || stop "Il manque l'outil « $outil ». Installe-le, puis relance cette commande." "The tool \"$outil\" is missing. Install it, then run this command again."
    done
}

# Lit une valeur de la partie « linux.launcher » de la liste (JSON écrit par tacfps-publier, une valeur par ligne).
valeur() { sed -n '/^  "linux": {/,/^  }/p' "$TMP/tacfps.json" | sed -n '/"launcher": {/,/}/p' | sed -n "s/^ *\"$1\": *\"\{0,1\}\([^\",]*\)\"\{0,1\},\{0,1\}\r\{0,1\}$/\1/p" | head -n1; }

# Rien n'est lu dans la liste avant que la signature de l'auteur soit vérifiée. Sans openssl 3, on s'arrête.
signature() {
    if ! command -v openssl >/dev/null || ! openssl version | grep -q '^OpenSSL [3-9]'; then
        stop "Il manque l'outil « openssl » (version 3), qui vérifie que VALOCRAFT vient bien de son auteur. Installe-le, puis relance cette commande." \
             "The tool \"openssl\" (version 3) is missing. It checks that VALOCRAFT really comes from its author. Install it, then run this command again."
    fi
    printf 'tacfps-publication\n' | cat - "$TMP/tacfps.json" > "$TMP/signe"
    printf -- '-----BEGIN PUBLIC KEY-----\nMCowBQYDK2VwAyEA%s\n-----END PUBLIC KEY-----\n' "$CLE" > "$TMP/cle.pem"
    base64 -d < "$TMP/tacfps.json.sig" > "$TMP/sig" 2>/dev/null || true
    openssl pkeyutl -verify -pubin -inkey "$TMP/cle.pem" -rawin -in "$TMP/signe" -sigfile "$TMP/sig" >/dev/null 2>&1 \
        || stop "La liste des versions n'est pas signée par l'auteur. Rien n'a été installé." "The version list is not signed by the author. Nothing was installed."
}

telecharge() {
    etape "Recherche de la dernière version" "Looking for the latest version"
    prends -sS -o "$TMP/tacfps.json" "${PAGE}tacfps.json" && prends -sS -o "$TMP/tacfps.json.sig" "${PAGE}tacfps.json.sig" \
        || stop "Page de VALOCRAFT injoignable. Vérifie ta connexion Internet, puis réessaie." "Cannot reach the VALOCRAFT page. Check your Internet connection and try again."
    signature
    local adresse empreinte
    VERSION="$(valeur version)"; adresse="$(valeur url)"; empreinte="$(valeur sha256)"
    [ -n "$VERSION" ] && [ -n "$adresse" ] && [ "${#empreinte}" = 64 ] || stop "Aucune version Linux n'est encore publiée." "No Linux version is published yet."
    etape "Téléchargement de VALOCRAFT $VERSION" "Downloading VALOCRAFT $VERSION"
    prends --progress-bar -o "$TMP/$IMAGE" "$adresse" || stop "Téléchargement interrompu. Relance la même commande." "Download interrupted. Run the same command again."
    printf '%s  %s\n' "$empreinte" "$TMP/$IMAGE" | sha256sum -c --status \
        || stop "Le fichier reçu est abîmé ou a changé. Rien n'a été installé. Si une version vient de sortir, réessaie dans cinq minutes." "The downloaded file is damaged or has changed. Nothing was installed. If a version was just released, try again in five minutes."
    FICHIER="$TMP/$IMAGE"
}

# Ouvre l'AppImage dans un dossier : pas besoin de FUSE, que beaucoup de distributions n'ont plus.
deballe() {
    etape "Installation" "Installing"
    cp -- "$FICHIER" "$TMP/ouvre.AppImage"; chmod +x "$TMP/ouvre.AppImage"
    (cd "$TMP" && ./ouvre.AppImage --appimage-extract >/dev/null) || stop "Le fichier du launcher ne s'ouvre pas." "The launcher file does not open."
    NEUF="$TMP/squashfs-root"
    [ -x "$NEUF/AppRun" ] || stop "Le fichier du launcher est incomplet." "The launcher file is incomplete."
    chmod -R u+rwX,go-w "$NEUF"
}

marche() { "$NEUF/AppRun" --version 2>"$TMP/erreur" | sed -n 's/^VALOCRAFT \([0-9][0-9.]*\)$/\1/p'; }

paquets() {
    case " $FAMILLE " in
        *" debian "* | *" ubuntu "*) echo "sudo apt-get install -y libegl1 libgl1 libgbm1 libfontconfig1 libfreetype6 libharfbuzz0b libfribidi0 libx11-6 libx11-xcb1 libxcb1 libwayland-client0 libgpg-error0 libasound2t64 libnss3 xdg-utils" ;;
        *" fedora "* | *" rhel "*) echo "sudo dnf install -y mesa-libEGL mesa-libGL mesa-libgbm fontconfig freetype harfbuzz fribidi libX11 libX11-xcb libxcb libwayland-client libgpg-error alsa-lib nss xdg-utils" ;;
        *" arch "*) echo "sudo pacman -S --needed --noconfirm mesa libglvnd fontconfig freetype2 harfbuzz fribidi libx11 libxcb wayland libgpg-error alsa-lib nss xdg-utils" ;;
        *suse*) echo "sudo zypper --non-interactive install Mesa-libEGL1 Mesa-libGL1 libgbm1 fontconfig libfreetype6 libharfbuzz0 libfribidi0 libX11-6 libX11-xcb1 libxcb1 libwayland-client0 libgpg-error0 libasound2 mozilla-nss xdg-utils" ;;
    esac
}

# Montre la commande qui installe ce qui manque, et ne la lance qu'avec l'accord du joueur. Faux : pas installé.
complete() {
    local commande
    commande="$(paquets)"
    if [ -z "$commande" ]; then
        t "  Installe ces bibliothèques avec l'outil de ta distribution, puis relance cette commande." "  Install these libraries with your distribution's tool, then run this command again."
        return 1
    fi
    # Debian 12 et Ubuntu 22.04 n'ont pas encore le nouveau nom de cette bibliothèque.
    case "$commande" in *libasound2t64*) apt-cache show libasound2t64 >/dev/null 2>&1 || commande="${commande/libasound2t64/libasound2}" ;; esac
    printf '  %s\n' "$commande"
    if ! demande "Les installer maintenant ? Ton mot de passe sera demandé par ton système." "Install them now? Your system will ask for your password."; then
        t "  Lance la commande ci-dessus, puis recommence l'installation." "  Run the command above, then start the installation again."
        return 1
    fi
    [ "$(id -u)" != 0 ] || commande="${commande#sudo }"
    # Texte écrit plus haut, sans rien venant du réseau : le découpage en mots est voulu.
    # shellcheck disable=SC2086
    $commande < /dev/null
}

verifie() {
    local vue
    vue="$(marche || true)"
    if [ -z "$vue" ]; then
        t "Il manque des éléments à ton système :" "Your system is missing some components:"
        sed 's/^/  /' "$TMP/erreur" | head -n 4
        complete || stop "VALOCRAFT n'a pas été installé." "VALOCRAFT was not installed."
        vue="$(marche || true)"
        [ -n "$vue" ] || { sed 's/^/  /' "$TMP/erreur" | head -n 6; stop "Le launcher ne démarre pas sur ce système. Rien n'a été changé dans VALOCRAFT." "The launcher does not start on this system. Nothing was changed in VALOCRAFT."; }
    fi
    VERSION="$vue"
}

# Change un lien d'un seul geste : à tout instant, il mène à une version entière.
lien() { ln -sfn -- "$1" "$2.neuf" && mv -fT -- "$2.neuf" "$2"; }

pose() {
    local empreinte dossier avant f
    empreinte="$(sha256sum "$FICHIER" | cut -c1-8)"
    dossier="versions/$VERSION-$empreinte"
    avant="$(readlink "$BASE/actuel" || true)"
    if [ ! -x "$BASE/$dossier/AppRun" ]; then
        rm -rf -- "${BASE:?}/$dossier"
        mv -- "$NEUF" "$BASE/$dossier"
    fi
    if [ -n "$avant" ] && [ "$avant" != "$dossier" ] && [ -x "$BASE/$avant/AppRun" ]; then lien "$avant" "$BASE/precedent"; fi
    lien "$dossier" "$BASE/actuel"
    for f in "$BASE"/versions/*; do
        case "versions/${f##*/}" in "$dossier" | "$(readlink "$BASE/precedent" || true)") ;; *) rm -rf -- "$f" ;; esac
    done
}

commandes() {
    mkdir -p "$BIN"
    cat > "$TMP/valocraft" <<'FIN'
#!/bin/sh
# Ouvre VALOCRAFT. Écrit par son installation.
exec "${XDG_DATA_HOME:-$HOME/.local/share}/valocraft/actuel/AppRun" "$@"
FIN
    cat > "$TMP/valocraft-precedent" <<'FIN'
#!/usr/bin/env bash
# Revient à la version précédente du launcher ; relancé, il remet la plus récente.
set -eu
B="${XDG_DATA_HOME:-$HOME/.local/share}/valocraft"
a="$(readlink "$B/actuel")"; p="$(readlink "$B/precedent" || true)"
if [ -z "$p" ] || [ ! -x "$B/$p/AppRun" ]; then echo "VALOCRAFT : pas de version précédente / no previous version"; exit 1; fi
ln -sfn -- "$p" "$B/actuel.neuf"; mv -fT -- "$B/actuel.neuf" "$B/actuel"
ln -sfn -- "$a" "$B/precedent.neuf"; mv -fT -- "$B/precedent.neuf" "$B/precedent"
v="${p#versions/}"; echo "VALOCRAFT : ${v%-*}"
FIN
    cat > "$TMP/valocraft-uninstall" <<'FIN'
#!/usr/bin/env bash
# Retire le launcher VALOCRAFT et ses raccourcis. Le jeu, les réglages et les captures du joueur restent.
set -eu
main() {
    D="${XDG_DATA_HOME:-$HOME/.local/share}"
    for p in /proc/[0-9]*; do
        case "$(readlink "$p/exe" 2>/dev/null || true)" in "$D"/valocraft/versions/*) echo "Ferme d'abord VALOCRAFT / Close VALOCRAFT first"; exit 1 ;; esac
    done
    rm -rf -- "$D/valocraft"
    rm -f -- "$D/applications/com.ulysse.tacfps.desktop" "$D/applications/com.ulysse.tacfps.minecraft.desktop" "$D"/icons/hicolor/*/apps/com.ulysse.tacfps.png
    command -v update-desktop-database >/dev/null && update-desktop-database -q "$D/applications" 2>/dev/null || true
    rm -f -- "$HOME/.local/bin/valocraft" "$HOME/.local/bin/valocraft-precedent" "$HOME/.local/bin/valocraft-uninstall"
    echo "VALOCRAFT est désinstallé / VALOCRAFT is uninstalled."
    [ ! -d "$D/com.ulysse.tacfps" ] || echo "Tes données restent ici / Your data stays here: $D/com.ulysse.tacfps"
}
main; exit
FIN
    local c
    for c in valocraft valocraft-precedent valocraft-uninstall; do chmod 755 "$TMP/$c"; mv -f -- "$TMP/$c" "$BIN/$c"; done
}

raccourci() {
    local taille image
    for taille in 32x32 128x128 256x256; do
        for image in "$BASE/actuel/usr/share/icons/hicolor/$taille"{,@2}/apps/tacfps-launcher.png; do
            [ -f "$image" ] || continue
            mkdir -p "$DONNEES/icons/hicolor/$taille/apps"
            cp -- "$image" "$DONNEES/icons/hicolor/$taille/apps/$APPLI.png"
        done
    done
    [ -f "$DONNEES/icons/hicolor/128x128/apps/$APPLI.png" ] || t "  L'icône n'a pas pu être posée." "  The icon could not be installed."
    mkdir -p "$DONNEES/applications"
    cat > "$DONNEES/applications/$APPLI.desktop" <<FIN
[Desktop Entry]
Type=Application
Name=VALOCRAFT
Comment=Tactical shooter in Minecraft
Comment[fr]=Jeu de tir tactique dans Minecraft
Exec="$BIN/valocraft"
Icon=$APPLI
Terminal=false
Categories=Game;ActionGame;
StartupWMClass=tacfps-launcher
FIN
    if command -v update-desktop-database >/dev/null; then update-desktop-database -q "$DONNEES/applications" 2>/dev/null || true; fi
    if command -v gtk-update-icon-cache >/dev/null; then gtk-update-icon-cache -qtf "$DONNEES/icons/hicolor" 2>/dev/null || true; fi
}

# VALOCRAFT s'ouvre avec le launcher de Minecraft. S'il manque, on propose celui de Mojang, pris chez Mojang.
minecraft() {
    if command -v minecraft-launcher >/dev/null || [ -x /opt/minecraft-launcher/minecraft-launcher ] || [ -x "$BASE/minecraft-launcher/minecraft-launcher" ]; then return; fi
    etape "Il manque le launcher officiel de Minecraft" "The official Minecraft launcher is missing"
    t "  VALOCRAFT en a besoin pour se lancer, avec un compte qui possède Minecraft: Java Edition." "  VALOCRAFT needs it to start, with an account that owns Minecraft: Java Edition."
    if demande "Le télécharger chez Mojang, pour ton compte seulement ?" "Download it from Mojang, for your account only?"; then
        if prends -sS -o "$TMP/minecraft.tar.gz" https://launcher.mojang.com/download/Minecraft.tar.gz && tar -xzf "$TMP/minecraft.tar.gz" -C "$TMP" && [ -x "$TMP/minecraft-launcher/minecraft-launcher" ]; then
            mv -- "$TMP/minecraft-launcher" "$BASE/minecraft-launcher"
            # Sans raccourci, le joueur ne pourrait pas l'ouvrir pour s'y connecter.
            cat > "$DONNEES/applications/$APPLI.minecraft.desktop" <<FIN
[Desktop Entry]
Type=Application
Name=Minecraft Launcher
Exec="$BASE/minecraft-launcher/minecraft-launcher"
Icon=applications-games
Terminal=false
Categories=Game;
FIN
            t "  Ouvre une fois « Minecraft Launcher » dans ton menu, connecte-toi, puis ferme-le." "  Open \"Minecraft Launcher\" once from your menu, sign in, then close it."
            if ! PATH="$PATH:/sbin:/usr/sbin" ldconfig -p 2>/dev/null | grep -q 'libnss3\.so'; then
                t "  Il lui manque une bibliothèque de ton système (libnss3) :" "  It needs a library your system does not have (libnss3):"
                complete || true
            fi
            return
        fi
        t "  Le téléchargement a échoué." "  The download failed."
    fi
    t "  Tu peux l'installer toi-même : https://www.minecraft.net/download" "  You can install it yourself: https://www.minecraft.net/download"
}

main() {
    local apres="" n=0 retrait
    OUI=0; FICHIER=""; VERSION=""
    while [ $# -gt 0 ]; do
        case "$1" in
            --fichier) FICHIER="$(readlink -f -- "$2")"; shift 2 ;;
            --apres) apres="$2"; shift 2 ;;
            --oui) OUI=1; shift ;;
            *) stop "Option inconnue : $1" "Unknown option: $1" ;;
        esac
    done
    systeme
    mkdir -p "$BASE/versions"
    # Même disque que l'installation : la mise en place est un simple changement de nom.
    TMP="$(mktemp -d "$BASE/.travail.XXXXXX")"
    trap menage EXIT
    if [ -n "$apres" ]; then
        # Le launcher se remplace : quoi qu'il arrive, il se rouvre, avec la nouvelle version ou l'ancienne.
        trap 'menage; "$BIN/valocraft" >/dev/null 2>&1 &' EXIT
        while kill -0 "$apres" 2>/dev/null && [ "$n" -lt 150 ]; do sleep 0.2; n=$((n + 1)); done
    fi
    [ -n "$FICHIER" ] || telecharge
    deballe
    verifie
    pose
    commandes
    raccourci
    if [ -n "$apres" ]; then return; fi
    minecraft
    [ "$("$BIN/valocraft" --version 2>/dev/null)" = "VALOCRAFT $VERSION" ] || stop "L'installation est posée, mais VALOCRAFT ne répond pas." "The installation is in place, but VALOCRAFT does not answer."
    etape "VALOCRAFT $VERSION est installé." "VALOCRAFT $VERSION is installed."
    t "  Tu le trouveras dans ton menu d'applications, sous le nom VALOCRAFT." "  You will find it in your applications menu, under the name VALOCRAFT."
    case ":$PATH:" in *":$BIN:"*) retrait=valocraft-uninstall ;; *) retrait="~/.local/bin/valocraft-uninstall" ;; esac
    t "  Pour le retirer un jour : $retrait" "  To remove it one day: $retrait"
}

main "$@"; exit
