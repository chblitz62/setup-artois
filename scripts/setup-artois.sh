#!/bin/bash

##############################################################################
# Script de configuration Firefox et Linux Mint XFCE
# Pour les territoires de Lens-Liévin et Hénin-Carvin
# Projet: Accompagnement au logiciel libre
##############################################################################

# Couleurs pour l'affichage
VERT='\033[0;32m'
BLEU='\033[0;34m'
JAUNE='\033[1;33m'
ROUGE='\033[0;31m'
NC='\033[0m' # No Color

# Fonction d'affichage
afficher_titre() {
    clear
    echo -e "${BLEU}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLEU}║                                                            ║${NC}"
    echo -e "${BLEU}║  ${VERT}Configuration Linux Mint - Territoire Artois${BLEU}          ║${NC}"
    echo -e "${BLEU}║                                                            ║${NC}"
    echo -e "${BLEU}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Fonction pour détecter le profil Firefox
detecter_profil_firefox() {
    FIREFOX_DIR="$HOME/.mozilla/firefox"
    
    if [ ! -d "$FIREFOX_DIR" ]; then
        echo -e "${JAUNE}Firefox n'est pas encore configuré. Lancement de Firefox...${NC}"
        firefox &
        sleep 5
        pkill firefox
        sleep 2
    fi
    
    PROFIL=$(ls -t "$FIREFOX_DIR" | grep "\.default-release" | head -n 1)
    
    if [ -z "$PROFIL" ]; then
        PROFIL=$(ls -t "$FIREFOX_DIR" | grep "\.default" | head -n 1)
    fi
    
    if [ -z "$PROFIL" ]; then
        echo -e "${ROUGE}Impossible de trouver le profil Firefox${NC}"
        return 1
    fi
    
    FIREFOX_PROFIL="$FIREFOX_DIR/$PROFIL"
    echo -e "${VERT}✓ Profil Firefox détecté: $PROFIL${NC}"
    return 0
}

# Fonction pour ajouter une page d'accueil personnalisée
configurer_page_accueil() {
    afficher_titre
    echo -e "${BLEU}═══ Configuration de la page d'accueil ═══${NC}\n"
    
    echo "Souhaitez-vous définir le portail Artois comme page d'accueil ?"
    echo "1) Oui, définir le portail local"
    echo "2) Non, garder la page par défaut"
    read -p "Votre choix (1 ou 2): " choix_accueil
    
    if [ "$choix_accueil" = "1" ]; then
        # Créer le fichier user.js pour configurer Firefox
        cat > "$FIREFOX_PROFIL/user.js" << 'EOF'
// Configuration page d'accueil - Portail Artois
user_pref("browser.startup.homepage", "file:///home/$USER/Documents/portail-artois.html");
user_pref("browser.startup.page", 1);
EOF
        echo -e "${VERT}✓ Page d'accueil configurée${NC}"
    fi
}

# Fonction pour créer les favoris Firefox
creer_favoris_firefox() {
    afficher_titre
    echo -e "${BLEU}═══ Sélection de votre commune ═══${NC}\n"
    
    echo "Choisissez votre agglomération :"
    echo "1) Lens-Liévin (36 communes)"
    echo "2) Hénin-Carvin (14 communes)"
    read -p "Votre choix (1 ou 2): " choix_agglo
    
    case $choix_agglo in
        1)
            AGGLO="Lens-Liévin"
            AGGLO_URL="https://www.agglo-lenslievin.fr"
            echo -e "\n${BLEU}Communes de Lens-Liévin :${NC}"
            echo "1) Lens              7) Avion           13) Loison-sous-Lens"
            echo "2) Liévin            8) Billy-Montigny  14) Méricourt"
            echo "3) Harnes            9) Bully-les-Mines 15) Sallaumines"
            echo "4) Hulluch          10) Éleu-dit-Leauwette 16) Vendin-le-Vieil"
            echo "5) Noyelles-Godault 11) Estevelles      17) Fouquières-lès-Lens"
            echo "6) Annay            12) Givenchy-en-Gohelle 18) Autre commune"
            ;;
        2)
            AGGLO="Hénin-Carvin"
            AGGLO_URL="https://www.agglo-henincarvin.fr"
            echo -e "\n${BLEU}Communes de Hénin-Carvin :${NC}"
            echo "1) Hénin-Beaumont    5) Libercourt       9) Courrières"
            echo "2) Carvin            6) Leforest        10) Dourges"
            echo "3) Oignies           7) Drocourt        11) Évin-Malmaison"
            echo "4) Noyelles-Godault  8) Harnes          12) Autre commune"
            ;;
        *)
            echo -e "${ROUGE}Choix invalide${NC}"
            return 1
            ;;
    esac
    
    read -p "Numéro de votre commune: " num_commune
    
    echo ""
    read -p "Nom de votre commune: " NOM_COMMUNE
    read -p "URL du site de votre mairie: " URL_MAIRIE
    
    # Installation de sqlite3 si nécessaire
    if ! command -v sqlite3 &> /dev/null; then
        echo -e "${JAUNE}Installation de sqlite3...${NC}"
        sudo apt-get update && sudo apt-get install -y sqlite3
    fi
    
    # Fichier de favoris Firefox
    PLACES_DB="$FIREFOX_PROFIL/places.sqlite"
    
    # Sauvegarde de la base de données
    cp "$PLACES_DB" "$PLACES_DB.backup"
    
    echo -e "\n${BLEU}Création des favoris...${NC}"
    
    # Créer un dossier "Accès aux droits" dans les favoris
    sqlite3 "$PLACES_DB" << EOF
-- Insérer le dossier principal "Mes Services Locaux"
INSERT OR IGNORE INTO moz_bookmarks (type, parent, position, title, dateAdded, lastModified)
VALUES (2, (SELECT id FROM moz_bookmarks WHERE parent=0 AND type=2 LIMIT 1), 0, 'Mes Services Locaux', strftime('%s','now')*1000000, strftime('%s','now')*1000000);

-- Insérer le dossier "Accès aux droits"
INSERT OR IGNORE INTO moz_bookmarks (type, parent, position, title, dateAdded, lastModified)
VALUES (2, (SELECT id FROM moz_bookmarks WHERE parent=0 AND type=2 LIMIT 1), 1, 'Accès aux droits', strftime('%s','now')*1000000, strftime('%s','now')*1000000);
EOF

    # Ajouter les favoris locaux
    ajouter_favori "Mairie de $NOM_COMMUNE" "$URL_MAIRIE" "Mes Services Locaux"
    ajouter_favori "Agglomération $AGGLO" "$AGGLO_URL" "Mes Services Locaux"
    
    # Ajouter les services d'accès aux droits
    ajouter_favori "CAF - Caisse d'Allocations Familiales" "https://www.caf.fr/allocataires/caf-du-pas-de-calais" "Accès aux droits"
    ajouter_favori "CPAM - Assurance Maladie" "https://www.ameli.fr" "Accès aux droits"
    ajouter_favori "France Travail" "https://www.francetravail.fr" "Accès aux droits"
    ajouter_favori "CARSAT - Retraite" "https://www.carsat-nordpicardie.fr" "Accès aux droits"
    ajouter_favori "Service-Public.fr" "https://www.service-public.fr" "Accès aux droits"
    ajouter_favori "Impôts - Particuliers" "https://www.impots.gouv.fr" "Accès aux droits"
    ajouter_favori "MSA - Mutualité Sociale Agricole" "https://www.msa.fr" "Accès aux droits"
    ajouter_favori "MDPH 62 - Maison du Handicap" "https://www.mdph62.fr" "Accès aux droits"
    ajouter_favori "Mon compte formation" "https://www.moncompteformation.gouv.fr" "Accès aux droits"
    ajouter_favori "Mes droits sociaux" "https://www.mesdroitssociaux.gouv.fr" "Accès aux droits"
    
    echo -e "${VERT}✓ Favoris créés avec succès${NC}"
}

# Fonction pour ajouter un favori
ajouter_favori() {
    local TITRE="$1"
    local URL="$2"
    local DOSSIER="$3"
    
    sqlite3 "$PLACES_DB" << EOF
-- Ajouter l'URL dans moz_places
INSERT OR IGNORE INTO moz_places (url, title, rev_host, visit_count, hidden, typed, frecency, last_visit_date)
VALUES ('$URL', '$TITRE', reverse(substr('$URL', instr('$URL', '://') + 3)) || '.', 0, 0, 0, -1, strftime('%s','now')*1000000);

-- Ajouter le favori dans moz_bookmarks
INSERT INTO moz_bookmarks (type, fk, parent, position, title, dateAdded, lastModified)
VALUES (1, 
    (SELECT id FROM moz_places WHERE url='$URL'), 
    (SELECT id FROM moz_bookmarks WHERE title='$DOSSIER' AND type=2 LIMIT 1),
    (SELECT COALESCE(MAX(position), 0) + 1 FROM moz_bookmarks WHERE parent=(SELECT id FROM moz_bookmarks WHERE title='$DOSSIER' AND type=2 LIMIT 1)),
    '$TITRE',
    strftime('%s','now')*1000000,
    strftime('%s','now')*1000000);
EOF
}

# Fonction pour configurer le fond d'écran en diaporama
configurer_fond_ecran() {
    afficher_titre
    echo -e "${BLEU}═══ Configuration du fond d'écran ═══${NC}\n"
    
    # Créer le dossier pour les fonds d'écran
    WALLPAPER_DIR="$HOME/Images/Fonds-Artois"
    mkdir -p "$WALLPAPER_DIR"
    
    echo "Configuration du diaporama de fonds d'écran..."
    echo ""
    echo "Options disponibles :"
    echo "1) Télécharger des photos des territoires (nécessite une connexion)"
    echo "2) Utiliser des fonds d'écran par défaut"
    echo "3) Configurer manuellement plus tard"
    read -p "Votre choix (1, 2 ou 3): " choix_wallpaper
    
    case $choix_wallpaper in
        1)
            telecharger_photos_territoire
            ;;
        2)
            copier_wallpapers_defaut
            ;;
        3)
            echo -e "${JAUNE}Vous pourrez ajouter vos photos dans: $WALLPAPER_DIR${NC}"
            ;;
    esac
    
    # Configuration du diaporama XFCE
    echo -e "\n${BLEU}Configuration du diaporama XFCE...${NC}"
    
    # Créer un script pour le changement automatique de fond d'écran
    cat > "$HOME/.config/wallpaper-rotation.sh" << 'SCRIPT_EOF'
#!/bin/bash
# Script de rotation des fonds d'écran
WALLPAPER_DIR="$HOME/Images/Fonds-Artois"
while true; do
    for img in "$WALLPAPER_DIR"/*.{jpg,jpeg,png}; do
        [ -f "$img" ] || continue
        xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitoreDP-1/workspace0/last-image -s "$img" 2>/dev/null
        xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/last-image -s "$img" 2>/dev/null
        sleep 300  # Changer toutes les 5 minutes
    done
done
SCRIPT_EOF
    
    chmod +x "$HOME/.config/wallpaper-rotation.sh"
    
    # Créer un fichier autostart
    mkdir -p "$HOME/.config/autostart"
    cat > "$HOME/.config/autostart/wallpaper-rotation.desktop" << 'DESKTOP_EOF'
[Desktop Entry]
Type=Application
Name=Rotation Fonds d'écran Artois
Exec=/bin/bash $HOME/.config/wallpaper-rotation.sh
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
DESKTOP_EOF
    
    echo -e "${VERT}✓ Diaporama configuré (changement toutes les 5 minutes)${NC}"
    echo -e "${JAUNE}Le diaporama démarrera au prochain démarrage${NC}"
    echo ""
    read -p "Voulez-vous démarrer le diaporama maintenant ? (o/n): " start_now
    if [ "$start_now" = "o" ]; then
        nohup "$HOME/.config/wallpaper-rotation.sh" &>/dev/null &
        echo -e "${VERT}✓ Diaporama démarré${NC}"
    fi
}

# Fonction pour télécharger des photos (exemple avec des photos libres)
telecharger_photos_territoire() {
    echo -e "${BLEU}Téléchargement de photos des territoires...${NC}"
    
    # Liste d'exemples de photos (à remplacer par de vraies URLs)
    # Pour un usage réel, vous pourriez utiliser des photos de Wikimedia Commons
    # ou demander aux utilisateurs de placer leurs propres photos
    
    echo -e "${JAUNE}Pour l'instant, veuillez placer vos photos dans:${NC}"
    echo -e "${JAUNE}$WALLPAPER_DIR${NC}"
    echo ""
    echo "Vous pouvez utiliser des photos de:"
    echo "- Wikimedia Commons (https://commons.wikimedia.org)"
    echo "- Photos personnelles de votre commune"
    echo "- Photos fournies par votre agglomération"
    
    xdg-open "$WALLPAPER_DIR" 2>/dev/null
}

# Fonction pour copier des wallpapers par défaut
copier_wallpapers_defaut() {
    echo -e "${BLEU}Utilisation des fonds d'écran par défaut de Linux Mint...${NC}"
    
    if [ -d "/usr/share/backgrounds" ]; then
        cp /usr/share/backgrounds/*.{jpg,png} "$WALLPAPER_DIR/" 2>/dev/null
        echo -e "${VERT}✓ Fonds d'écran copiés${NC}"
    fi
}

# Fonction pour créer le portail HTML local
creer_portail_local() {
    afficher_titre
    echo -e "${BLEU}═══ Création du portail local ═══${NC}\n"
    
    PORTAIL_FILE="$HOME/Documents/portail-artois.html"
    
    # Copier le fichier HTML uploadé s'il existe
    if [ -f "/mnt/user-data/uploads/index.html" ]; then
        cp "/mnt/user-data/uploads/index.html" "$PORTAIL_FILE"
        echo -e "${VERT}✓ Portail créé: $PORTAIL_FILE${NC}"
        echo -e "${JAUNE}Vous pouvez ouvrir ce fichier avec Firefox${NC}"
    else
        echo -e "${ROUGE}Fichier HTML de base non trouvé${NC}"
    fi
}

# Fonction d'installation des outils complémentaires
installer_outils_complementaires() {
    afficher_titre
    echo -e "${BLEU}═══ Outils complémentaires recommandés ═══${NC}\n"
    
    echo "Souhaitez-vous installer des outils supplémentaires ?"
    echo ""
    echo "1) LibreOffice (traitement de texte, tableur)"
    echo "2) GIMP (retouche photo)"
    echo "3) VLC (lecteur multimédia)"
    echo "4) Thunderbird (courrier électronique)"
    echo "5) Tout installer"
    echo "6) Passer cette étape"
    echo ""
    read -p "Votre choix (1-6): " choix_outils
    
    case $choix_outils in
        1)
            sudo apt-get install -y libreoffice libreoffice-l10n-fr
            ;;
        2)
            sudo apt-get install -y gimp gimp-help-fr
            ;;
        3)
            sudo apt-get install -y vlc
            ;;
        4)
            sudo apt-get install -y thunderbird thunderbird-l10n-fr
            ;;
        5)
            sudo apt-get install -y libreoffice libreoffice-l10n-fr gimp gimp-help-fr vlc thunderbird thunderbird-l10n-fr
            ;;
        6)
            echo "Installation des outils ignorée"
            ;;
    esac
}

# Fonction pour créer un guide utilisateur
creer_guide_utilisateur() {
    afficher_titre
    echo -e "${BLEU}═══ Création du guide utilisateur ═══${NC}\n"
    
    GUIDE_FILE="$HOME/Documents/Guide-Linux-Artois.txt"
    
    cat > "$GUIDE_FILE" << 'EOF'
╔══════════════════════════════════════════════════════════════════╗
║                                                                  ║
║          GUIDE DE DÉMARRAGE - LINUX MINT XFCE                    ║
║              Territoire Artois - Logiciel Libre                  ║
║                                                                  ║
╚══════════════════════════════════════════════════════════════════╝

📚 BIENVENUE DANS LE MONDE DU LOGICIEL LIBRE !

Ce guide vous accompagne dans vos premiers pas avec Linux Mint.

═══════════════════════════════════════════════════════════════════

🌐 NAVIGUER SUR INTERNET AVEC FIREFOX

Firefox est votre navigateur web. Pour le lancer :
- Cliquez sur l'icône Firefox dans la barre du bas
- Ou : Menu > Internet > Firefox

Vos favoris ont été configurés dans deux dossiers :
1. "Mes Services Locaux" : votre mairie et agglomération
2. "Accès aux droits" : CAF, CPAM, France Travail, etc.

═══════════════════════════════════════════════════════════════════

🖼️ FOND D'ÉCRAN EN DIAPORAMA

Un diaporama de photos de votre territoire a été configuré.
Les images changent automatiquement toutes les 5 minutes.

Pour ajouter vos propres photos :
1. Ouvrez le dossier "Images/Fonds-Artois" dans votre dossier personnel
2. Copiez-y vos photos (formats JPG ou PNG)
3. Elles apparaîtront automatiquement dans le diaporama

Pour modifier la vitesse du diaporama :
- Ouvrez le fichier .config/wallpaper-rotation.sh
- Changez la valeur "sleep 300" (300 = 5 minutes)

═══════════════════════════════════════════════════════════════════

📁 ORGANISER VOS FICHIERS

Le gestionnaire de fichiers s'appelle "Thunar" :
- Menu > Accessoires > Gestionnaire de fichiers

Dossiers importants :
- Documents : pour vos fichiers personnels
- Téléchargements : fichiers téléchargés depuis Internet
- Images : vos photos
- Bureau : ce qui apparaît sur votre écran d'accueil

═══════════════════════════════════════════════════════════════════

✉️ COURRIER ÉLECTRONIQUE

Si vous avez installé Thunderbird :
- Menu > Internet > Thunderbird
- Suivez l'assistant pour configurer votre adresse email

═══════════════════════════════════════════════════════════════════

📝 TRAITEMENT DE TEXTE

LibreOffice Writer (équivalent de Microsoft Word) :
- Menu > Bureautique > LibreOffice Writer

Autres applications LibreOffice :
- Calc : tableur (comme Excel)
- Impress : présentations (comme PowerPoint)

═══════════════════════════════════════════════════════════════════

🔧 INSTALLER DE NOUVEAUX LOGICIELS

Gestionnaire de logiciels :
- Menu > Administration > Gestionnaire de logiciels
- Cherchez le logiciel souhaité
- Cliquez sur "Installer"

Tout est gratuit et vérifié pour votre sécurité !

═══════════════════════════════════════════════════════════════════

🆘 BESOIN D'AIDE ?

Sites utiles :
- Forum Linux Mint : https://forums.linuxmint.com
- Documentation française : https://linuxmint-installation-guide.readthedocs.io/fr

Support local :
- Contactez l'association qui vous a accompagné
- Participez aux ateliers numériques de votre commune

═══════════════════════════════════════════════════════════════════

💡 CONSEILS DE SÉCURITÉ

✓ Mettez à jour régulièrement votre système
  (icône bouclier dans la barre du bas)

✓ Ne donnez jamais votre mot de passe à quelqu'un

✓ Méfiez-vous des emails suspects

✓ Utilisez des mots de passe différents pour chaque site

═══════════════════════════════════════════════════════════════════

🎉 PROFITEZ DE VOTRE LIBERTÉ NUMÉRIQUE !

Avec Linux et les logiciels libres, vous êtes maître de votre
ordinateur. Pas de publicité, pas de surveillance, pas de limitation.

Bienvenue dans la communauté du libre !

═══════════════════════════════════════════════════════════════════
EOF

    echo -e "${VERT}✓ Guide créé: $GUIDE_FILE${NC}"
    
    # Ouvrir le guide
    read -p "Voulez-vous lire le guide maintenant ? (o/n): " lire_guide
    if [ "$lire_guide" = "o" ]; then
        xdg-open "$GUIDE_FILE"
    fi
}

# Menu principal
menu_principal() {
    while true; do
        afficher_titre
        echo -e "${BLEU}QUE SOUHAITEZ-VOUS FAIRE ?${NC}\n"
        echo "1) Configuration complète (recommandé pour débutants)"
        echo "2) Configurer Firefox uniquement"
        echo "3) Configurer le fond d'écran uniquement"
        echo "4) Créer le portail local"
        echo "5) Installer des outils complémentaires"
        echo "6) Créer/afficher le guide utilisateur"
        echo "7) Quitter"
        echo ""
        read -p "Votre choix (1-7): " choix_menu
        
        case $choix_menu in
            1)
                detecter_profil_firefox
                configurer_page_accueil
                creer_favoris_firefox
                configurer_fond_ecran
                creer_portail_local
                installer_outils_complementaires
                creer_guide_utilisateur
                
                afficher_titre
                echo -e "${VERT}╔════════════════════════════════════════════════════════╗${NC}"
                echo -e "${VERT}║                                                        ║${NC}"
                echo -e "${VERT}║  ✓ Configuration terminée avec succès !               ║${NC}"
                echo -e "${VERT}║                                                        ║${NC}"
                echo -e "${VERT}║  Votre système est prêt à l'emploi.                   ║${NC}"
                echo -e "${VERT}║  Bon surf sur le territoire Artois !                  ║${NC}"
                echo -e "${VERT}║                                                        ║${NC}"
                echo -e "${VERT}╚════════════════════════════════════════════════════════╝${NC}"
                echo ""
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            2)
                detecter_profil_firefox
                configurer_page_accueil
                creer_favoris_firefox
                echo -e "\n${VERT}✓ Firefox configuré${NC}"
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            3)
                configurer_fond_ecran
                echo -e "\n${VERT}✓ Fond d'écran configuré${NC}"
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            4)
                creer_portail_local
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            5)
                installer_outils_complementaires
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            6)
                creer_guide_utilisateur
                read -p "Appuyez sur Entrée pour continuer..."
                ;;
            7)
                echo -e "\n${VERT}Au revoir ! N'hésitez pas à relancer ce script si besoin.${NC}\n"
                exit 0
                ;;
            *)
                echo -e "${ROUGE}Choix invalide${NC}"
                sleep 2
                ;;
        esac
    done
}

# Vérifications préliminaires
verifier_environnement() {
    afficher_titre
    echo -e "${BLEU}Vérification de l'environnement...${NC}\n"
    
    # Vérifier que c'est bien Linux Mint
    if [ ! -f /etc/linuxmint/info ]; then
        echo -e "${JAUNE}⚠ Ce script est optimisé pour Linux Mint${NC}"
        echo -e "${JAUNE}Il peut fonctionner sur d'autres distributions Ubuntu/Debian${NC}"
        read -p "Continuer quand même ? (o/n): " continuer
        if [ "$continuer" != "o" ]; then
            exit 1
        fi
    fi
    
    # Vérifier que Firefox est installé
    if ! command -v firefox &> /dev/null; then
        echo -e "${JAUNE}Firefox n'est pas installé${NC}"
        read -p "Voulez-vous installer Firefox ? (o/n): " installer_ff
        if [ "$installer_ff" = "o" ]; then
            sudo apt-get update
            sudo apt-get install -y firefox firefox-locale-fr
        else
            echo -e "${ROUGE}Firefox est nécessaire pour ce script${NC}"
            exit 1
        fi
    fi
    
    echo -e "${VERT}✓ Environnement vérifié${NC}"
    sleep 2
}

##############################################################################
# PROGRAMME PRINCIPAL
##############################################################################

# Vérifier l'environnement
verifier_environnement

# Lancer le menu principal
menu_principal
