#!/bin/bash

##############################################################################
# Script d'installation rapide - Configuration Artois
# À utiliser en atelier ou pour un déploiement collectif
##############################################################################

VERT='\033[0;32m'
BLEU='\033[0;34m'
JAUNE='\033[1;33m'
NC='\033[0m'

echo -e "${BLEU}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║     Installation - Configuration Linux Mint Artois        ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

# Créer la structure de dossiers
echo -e "${BLEU}Création de la structure de dossiers...${NC}"
mkdir -p ~/Bureau/Configuration-Artois
mkdir -p ~/Documents
mkdir -p ~/Images/Fonds-Artois
mkdir -p ~/.config/autostart

# Copier les fichiers nécessaires depuis le répertoire courant
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -f "$SCRIPT_DIR/scripts/setup-artois.sh" ]; then
    cp "$SCRIPT_DIR/scripts/setup-artois.sh" ~/Bureau/Configuration-Artois/
    chmod +x ~/Bureau/Configuration-Artois/setup-artois.sh
    echo -e "${VERT}✓ Script principal copié${NC}"
else
    echo -e "${JAUNE}⚠ Script principal non trouvé dans le répertoire courant${NC}"
fi

if [ -f "$SCRIPT_DIR/web/index.html" ]; then
    cp "$SCRIPT_DIR/web/index.html" ~/Documents/portail-artois.html
    echo -e "${VERT}✓ Portail HTML copié${NC}"
else
    echo -e "${JAUNE}⚠ Fichier index.html non trouvé${NC}"
fi

if [ -f "$SCRIPT_DIR/docs/README-Configuration-Artois.md" ]; then
    cp "$SCRIPT_DIR/docs/README-Configuration-Artois.md" ~/Documents/
    echo -e "${VERT}✓ Documentation copiée${NC}"
elif [ -f "$SCRIPT_DIR/README.md" ]; then
    cp "$SCRIPT_DIR/README.md" ~/Documents/README-Configuration-Artois.md
    echo -e "${VERT}✓ Documentation copiée${NC}"
fi

# Créer un lanceur sur le Bureau
cat > ~/Bureau/Configuration-Artois.desktop << 'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=Configuration Artois
Comment=Configuration Linux Mint pour le territoire Artois
Exec=bash -c "cd ~/Bureau/Configuration-Artois && ./setup-artois.sh; exec bash"
Icon=preferences-system
Terminal=true
Categories=System;Settings;
EOF

chmod +x ~/Bureau/Configuration-Artois.desktop

# Rendre le lanceur de confiance (Linux Mint)
if command -v gio &> /dev/null; then
    gio set ~/Bureau/Configuration-Artois.desktop "metadata::trusted" true
fi

echo -e "\n${VERT}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${VERT}║                                                            ║${NC}"
echo -e "${VERT}║  ✓ Installation terminée !                                ║${NC}"
echo -e "${VERT}║                                                            ║${NC}"
echo -e "${VERT}║  Sur votre Bureau, vous trouverez maintenant :            ║${NC}"
echo -e "${VERT}║  - L'icône 'Configuration Artois'                         ║${NC}"
echo -e "${VERT}║  - Le dossier 'Configuration-Artois' avec le script       ║${NC}"
echo -e "${VERT}║                                                            ║${NC}"
echo -e "${VERT}║  Double-cliquez sur l'icône pour lancer la configuration  ║${NC}"
echo -e "${VERT}║                                                            ║${NC}"
echo -e "${VERT}╚════════════════════════════════════════════════════════════╝${NC}"

echo -e "\n${BLEU}Voulez-vous lancer la configuration maintenant ?${NC}"
read -p "Appuyez sur Entrée pour lancer, ou Ctrl+C pour quitter : "

cd ~/Bureau/Configuration-Artois
./setup-artois.sh
