#!/bin/bash

##############################################################################
# Script de test - Configuration Artois
# Vérifie que tous les composants sont correctement installés
##############################################################################

VERT='\033[0;32m'
BLEU='\033[0;34m'
JAUNE='\033[1;33m'
ROUGE='\033[0;31m'
NC='\033[0m'

ERREURS=0
AVERTISSEMENTS=0

echo -e "${BLEU}"
cat << 'EOF'
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║         Test de Configuration Linux Mint Artois           ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}\n"

# Fonction de test
tester() {
    local description="$1"
    local commande="$2"
    local critique="${3:-non}"
    
    echo -n "⏳ Test : $description ... "
    
    if eval "$commande" &>/dev/null; then
        echo -e "${VERT}✓ OK${NC}"
        return 0
    else
        if [ "$critique" = "oui" ]; then
            echo -e "${ROUGE}✗ ERREUR${NC}"
            ((ERREURS++))
        else
            echo -e "${JAUNE}⚠ AVERTISSEMENT${NC}"
            ((AVERTISSEMENTS++))
        fi
        return 1
    fi
}

# Fonction de test avec résultat
tester_avec_resultat() {
    local description="$1"
    local commande="$2"
    local critique="${3:-non}"
    
    echo -e "\n${BLEU}═══ $description${NC}"
    
    local resultat=$(eval "$commande" 2>&1)
    
    if [ $? -eq 0 ]; then
        echo -e "${VERT}✓ OK${NC}"
        if [ -n "$resultat" ]; then
            echo "$resultat"
        fi
        return 0
    else
        if [ "$critique" = "oui" ]; then
            echo -e "${ROUGE}✗ ERREUR${NC}"
            ((ERREURS++))
        else
            echo -e "${JAUNE}⚠ AVERTISSEMENT${NC}"
            ((AVERTISSEMENTS++))
        fi
        if [ -n "$resultat" ]; then
            echo "$resultat"
        fi
        return 1
    fi
}

echo -e "${BLEU}═══ Tests du système ═══${NC}\n"

# Test de l'OS
tester "Système d'exploitation" "cat /etc/os-release | grep -i mint"

# Test de l'environnement de bureau
tester "XFCE installé" "which xfce4-session"

# Test des outils de base
tester "Bash disponible" "which bash" "oui"
tester "SQLite3 installé" "which sqlite3"

echo -e "\n${BLEU}═══ Tests des logiciels ═══${NC}\n"

# Test Firefox
tester "Firefox installé" "which firefox" "oui"
tester "Firefox locale française" "dpkg -l | grep firefox-locale-fr"

# Test des outils optionnels
tester "LibreOffice installé" "which libreoffice"
tester "GIMP installé" "which gimp"
tester "VLC installé" "which vlc"
tester "Thunderbird installé" "which thunderbird"

echo -e "\n${BLEU}═══ Tests de la structure de fichiers ═══${NC}\n"

# Test de la structure de dossiers
tester "Dossier Bureau existe" "test -d ~/Bureau"
tester "Dossier Documents existe" "test -d ~/Documents"
tester "Dossier Images existe" "test -d ~/Images"
tester "Dossier Configuration existe" "test -d ~/.config"

# Test des fichiers spécifiques
tester "Dossier Fonds-Artois existe" "test -d ~/Images/Fonds-Artois"
tester "Dossier autostart existe" "test -d ~/.config/autostart"

echo -e "\n${BLEU}═══ Tests de Firefox ═══${NC}\n"

# Détection du profil Firefox
FIREFOX_DIR="$HOME/.mozilla/firefox"
if [ -d "$FIREFOX_DIR" ]; then
    PROFIL=$(ls -t "$FIREFOX_DIR" | grep "\.default" | head -n 1)
    
    if [ -n "$PROFIL" ]; then
        echo -e "${VERT}✓ Profil Firefox détecté : $PROFIL${NC}"
        
        FIREFOX_PROFIL="$FIREFOX_DIR/$PROFIL"
        
        # Test de la base de données
        tester "Base de données places.sqlite" "test -f $FIREFOX_PROFIL/places.sqlite"
        
        # Test de la sauvegarde
        if [ -f "$FIREFOX_PROFIL/places.sqlite.backup" ]; then
            echo -e "${VERT}✓ Sauvegarde de la base de données trouvée${NC}"
        fi
        
        # Test du fichier user.js
        if [ -f "$FIREFOX_PROFIL/user.js" ]; then
            echo -e "${VERT}✓ Fichier user.js trouvé${NC}"
            echo "Contenu :"
            cat "$FIREFOX_PROFIL/user.js"
        else
            echo -e "${JAUNE}⚠ Fichier user.js non trouvé (page d'accueil non configurée)${NC}"
            ((AVERTISSEMENTS++))
        fi
        
        # Test des favoris
        if [ -f "$FIREFOX_PROFIL/places.sqlite" ]; then
            echo -e "\n${BLEU}Analyse des favoris...${NC}"
            
            # Compter les dossiers de favoris
            DOSSIERS=$(sqlite3 "$FIREFOX_PROFIL/places.sqlite" "SELECT COUNT(*) FROM moz_bookmarks WHERE type=2 AND title IS NOT NULL;" 2>/dev/null)
            echo "Nombre de dossiers de favoris : $DOSSIERS"
            
            # Compter les favoris
            FAVORIS=$(sqlite3 "$FIREFOX_PROFIL/places.sqlite" "SELECT COUNT(*) FROM moz_bookmarks WHERE type=1;" 2>/dev/null)
            echo "Nombre total de favoris : $FAVORIS"
            
            # Lister les dossiers personnalisés
            echo -e "\n${BLEU}Dossiers de favoris personnalisés :${NC}"
            sqlite3 "$FIREFOX_PROFIL/places.sqlite" "SELECT title FROM moz_bookmarks WHERE type=2 AND (title LIKE '%Service%' OR title LIKE '%droits%' OR title LIKE '%Local%');" 2>/dev/null
        fi
    else
        echo -e "${ROUGE}✗ Profil Firefox non trouvé${NC}"
        ((ERREURS++))
    fi
else
    echo -e "${ROUGE}✗ Firefox n'est pas configuré${NC}"
    ((ERREURS++))
fi

echo -e "\n${BLEU}═══ Tests du diaporama ═══${NC}\n"

# Test du script de rotation
if [ -f "$HOME/.config/wallpaper-rotation.sh" ]; then
    echo -e "${VERT}✓ Script wallpaper-rotation.sh trouvé${NC}"
    tester "Script exécutable" "test -x $HOME/.config/wallpaper-rotation.sh"
    
    # Afficher la configuration
    echo -e "\n${BLEU}Configuration du diaporama :${NC}"
    grep "sleep" "$HOME/.config/wallpaper-rotation.sh" || echo "Configuration par défaut"
else
    echo -e "${JAUNE}⚠ Script wallpaper-rotation.sh non trouvé${NC}"
    ((AVERTISSEMENTS++))
fi

# Test du fichier autostart
if [ -f "$HOME/.config/autostart/wallpaper-rotation.desktop" ]; then
    echo -e "${VERT}✓ Fichier autostart trouvé${NC}"
else
    echo -e "${JAUNE}⚠ Fichier autostart non trouvé (diaporama ne démarrera pas automatiquement)${NC}"
    ((AVERTISSEMENTS++))
fi

# Test des images
if [ -d "$HOME/Images/Fonds-Artois" ]; then
    NB_IMAGES=$(find "$HOME/Images/Fonds-Artois" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" \) | wc -l)
    echo "Nombre d'images dans le diaporama : $NB_IMAGES"
    
    if [ $NB_IMAGES -eq 0 ]; then
        echo -e "${JAUNE}⚠ Aucune image trouvée pour le diaporama${NC}"
        ((AVERTISSEMENTS++))
    fi
fi

echo -e "\n${BLEU}═══ Tests du portail local ═══${NC}\n"

# Test du portail HTML
if [ -f "$HOME/Documents/portail-artois.html" ]; then
    echo -e "${VERT}✓ Portail HTML trouvé${NC}"
    
    # Vérifier que c'est un fichier HTML valide
    if grep -q "<!DOCTYPE html>" "$HOME/Documents/portail-artois.html"; then
        echo -e "${VERT}✓ Fichier HTML valide${NC}"
    else
        echo -e "${ROUGE}✗ Fichier HTML invalide${NC}"
        ((ERREURS++))
    fi
    
    # Afficher la taille
    TAILLE=$(du -h "$HOME/Documents/portail-artois.html" | cut -f1)
    echo "Taille du fichier : $TAILLE"
else
    echo -e "${JAUNE}⚠ Portail HTML non trouvé${NC}"
    ((AVERTISSEMENTS++))
fi

echo -e "\n${BLEU}═══ Tests du guide utilisateur ═══${NC}\n"

# Test du guide
if [ -f "$HOME/Documents/Guide-Linux-Artois.txt" ]; then
    echo -e "${VERT}✓ Guide utilisateur trouvé${NC}"
    TAILLE_GUIDE=$(du -h "$HOME/Documents/Guide-Linux-Artois.txt" | cut -f1)
    echo "Taille du guide : $TAILLE_GUIDE"
else
    echo -e "${JAUNE}⚠ Guide utilisateur non trouvé${NC}"
    ((AVERTISSEMENTS++))
fi

echo -e "\n${BLEU}═══ Tests des permissions ═══${NC}\n"

# Test des permissions
tester "Droits lecture .config" "test -r ~/.config"
tester "Droits écriture Images" "test -w ~/Images"
tester "Droits écriture Documents" "test -w ~/Documents"

echo -e "\n${BLEU}═══ Tests réseau (optionnel) ═══${NC}\n"

# Test de connectivité (non critique)
tester "Connexion Internet" "ping -c 1 google.com" 
tester "Accès CAF" "curl -s -I https://www.caf.fr | head -n 1"
tester "Accès CPAM" "curl -s -I https://www.ameli.fr | head -n 1"

# Résumé
echo -e "\n${BLEU}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                     RÉSUMÉ DES TESTS                       ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

if [ $ERREURS -eq 0 ] && [ $AVERTISSEMENTS -eq 0 ]; then
    echo -e "${VERT}✓ Tous les tests sont passés avec succès !${NC}"
    echo -e "${VERT}  Votre configuration est complète et fonctionnelle.${NC}"
elif [ $ERREURS -eq 0 ]; then
    echo -e "${JAUNE}⚠ Tests terminés avec $AVERTISSEMENTS avertissement(s)${NC}"
    echo -e "${JAUNE}  La configuration fonctionne mais peut être améliorée.${NC}"
else
    echo -e "${ROUGE}✗ Tests terminés avec $ERREURS erreur(s) et $AVERTISSEMENTS avertissement(s)${NC}"
    echo -e "${ROUGE}  Certains éléments nécessitent votre attention.${NC}"
fi

echo ""
echo -e "${BLEU}Détails :${NC}"
echo "  - Erreurs critiques : $ERREURS"
echo "  - Avertissements : $AVERTISSEMENTS"

if [ $ERREURS -gt 0 ]; then
    echo ""
    echo -e "${JAUNE}Pour résoudre les erreurs, relancez le script de configuration :${NC}"
    echo "  ~/Bureau/Configuration-Artois/setup-artois.sh"
fi

echo ""
echo -e "${BLEU}Pour plus d'informations, consultez :${NC}"
echo "  ~/Documents/README-Configuration-Artois.md"
echo "  ~/Documents/Guide-Linux-Artois.txt"

exit $ERREURS
