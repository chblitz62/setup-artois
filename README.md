# 🐧 Setup Artois - Configuration Linux Mint

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Linux Mint](https://img.shields.io/badge/Linux%20Mint-XFCE-87CF3E?logo=linux-mint)](https://linuxmint.com/)
[![Bash](https://img.shields.io/badge/Bash-4EAA25?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)

## 🎯 Objectif

Ce projet accompagne les nouveaux utilisateurs de Linux Mint XFCE dans la personnalisation de leur environnement, avec un focus sur l'accès aux services locaux et aux droits sociaux pour les territoires de Lens-Liévin et Hénin-Carvin (Pas-de-Calais, France).

Développé par [Les Amis de Mandela](https://www.lesamisdemandela.org/) - Avion, dans le cadre de l'accompagnement au logiciel libre et à l'inclusion numérique.

## ✨ Fonctionnalités

### 1. Configuration Firefox
- Ajout automatique des favoris de votre commune
- Création d'un dossier "Mes Services Locaux" avec :
  - Site de votre mairie
  - Site de votre agglomération
- Création d'un dossier "Accès aux droits" avec :
  - CAF (Caisse d'Allocations Familiales)
  - CPAM (Assurance Maladie)
  - France Travail
  - CARSAT (Retraite)
  - Service-Public.fr
  - Impôts - Particuliers
  - MSA (Mutualité Sociale Agricole)
  - MDPH 62 (Maison du Handicap)
  - Mon compte formation
  - Mes droits sociaux
- Configuration optionnelle du portail local comme page d'accueil

### 2. Fond d'écran en diaporama
- Configuration automatique d'un diaporama
- Changement d'image toutes les 5 minutes (personnalisable)
- Démarrage automatique au lancement de la session
- Possibilité d'ajouter vos propres photos du territoire

### 3. Portail local
- Création d'une copie locale du portail HTML
- Accessible hors connexion
- Peut être défini comme page d'accueil Firefox

### 4. Outils complémentaires
- Installation optionnelle de :
  - LibreOffice (suite bureautique)
  - GIMP (retouche photo)
  - VLC (lecteur multimédia)
  - Thunderbird (courrier électronique)

### 5. Guide utilisateur
- Guide complet en français
- Conseils pour débutants
- Astuces de sécurité
- Ressources d'aide

## 📋 Prérequis

- Linux Mint (XFCE de préférence)
- Connexion Internet (pour l'installation d'outils complémentaires)
- Droits sudo (pour l'installation de paquets)

## 📁 Structure du projet

```
setup-artois/
├── scripts/              # Scripts principaux
│   ├── install.sh       # Installation initiale
│   ├── setup-artois.sh  # Configuration interactive
│   └── test-config.sh   # Tests et vérification
├── web/                 # Portail web local
│   └── index.html       # Page d'accueil personnalisable
├── images/              # Photos du territoire pour fond d'écran
│   └── README.md        # Instructions pour ajouter des images
├── docs/                # Documentation
│   ├── LISEZ-MOI.txt           # Première lecture
│   ├── DEMARRAGE-RAPIDE.md     # Guide rapide
│   ├── CHECKLIST-ATELIER.md    # Pour animateurs
│   ├── AIDE-MEMOIRE.txt        # Imprimable pour participants
│   └── RECAPITULATIF-PROJET.md # Vue d'ensemble complète
├── COMMUNES.md          # Liste des 50 communes supportées
├── README.md            # Ce fichier
├── LICENSE              # Licence Apache 2.0
└── .gitignore           # Fichiers ignorés par Git
```

## 🚀 Installation et utilisation

### Méthode 1 : Téléchargement direct

```bash
# Cloner le dépôt
git clone https://github.com/chblitz62/setup-artois.git
cd setup-artois

# Rendre les scripts exécutables
chmod +x scripts/*.sh

# Lancer l'installation
./scripts/install.sh
```

### Méthode 2 : Depuis une clé USB

1. Téléchargez le dépôt en ZIP depuis GitHub
2. Décompressez sur une clé USB
3. Insérez la clé USB dans l'ordinateur
4. Ouvrez le gestionnaire de fichiers et naviguez jusqu'à la clé
5. Ouvrez le dossier `scripts/`
6. Clic droit sur `install.sh` > Propriétés > Permissions
7. Cochez "Autoriser l'exécution du fichier comme un programme"
8. Double-cliquez sur le fichier

### Méthode 3 : Pour les ateliers (installation collective)

```bash
# Cloner le dépôt sur chaque poste
git clone https://github.com/chblitz62/setup-artois.git ~/setup-artois
cd ~/setup-artois

# Rendre exécutables
chmod +x scripts/*.sh

# Lancer l'installation
./scripts/install.sh
```

## 📖 Guide d'utilisation

### Menu principal

Au lancement, le script affiche un menu avec 7 options :

1. **Configuration complète** (recommandé pour débutants)
   - Lance toutes les étapes automatiquement
   - Idéal pour une première installation

2. **Configurer Firefox uniquement**
   - Ajoute les favoris sans toucher au reste du système

3. **Configurer le fond d'écran uniquement**
   - Met en place le diaporama

4. **Créer le portail local**
   - Copie le fichier HTML dans Documents

5. **Installer des outils complémentaires**
   - Installation optionnelle de logiciels

6. **Créer/afficher le guide utilisateur**
   - Génère ou affiche le guide

7. **Quitter**

### Processus de configuration complète

1. **Choix de l'agglomération**
   - Lens-Liévin (36 communes)
   - Hénin-Carvin (14 communes)

2. **Sélection de la commune**
   - Liste des communes principales
   - Possibilité de saisir manuellement

3. **Saisie des informations**
   - Nom de la commune
   - URL du site de la mairie

4. **Configuration Firefox**
   - Création automatique des favoris
   - Proposition de page d'accueil

5. **Configuration fond d'écran**
   - Choix du mode (téléchargement/défaut/manuel)
   - Activation du diaporama

6. **Création du portail local**
   - Copie du fichier HTML

7. **Outils complémentaires**
   - Installation optionnelle

8. **Guide utilisateur**
   - Création du guide
   - Option de lecture immédiate

## 🗂️ Structure des fichiers créés

```
$HOME/
├── .mozilla/firefox/
│   └── [profil]/
│       ├── places.sqlite (favoris modifiés)
│       └── user.js (configuration page d'accueil)
├── .config/
│   ├── wallpaper-rotation.sh (script diaporama)
│   └── autostart/
│       └── wallpaper-rotation.desktop (lancement auto)
├── Images/
│   └── Fonds-Artois/ (photos du territoire)
└── Documents/
    ├── portail-artois.html (portail local)
    └── Guide-Linux-Artois.txt (guide utilisateur)
```

## 🎨 Personnalisation

### Modifier la vitesse du diaporama

Éditez le fichier `~/.config/wallpaper-rotation.sh` :

```bash
sleep 300  # 300 secondes = 5 minutes
```

Changez la valeur selon vos préférences :
- 60 = 1 minute
- 180 = 3 minutes
- 600 = 10 minutes

### Ajouter vos propres photos

1. Ouvrez le dossier `~/Images/Fonds-Artois/`
2. Copiez vos photos (formats JPG, JPEG ou PNG)
3. Elles apparaîtront automatiquement dans le diaporama

### Modifier le portail HTML

Le fichier `~/Documents/portail-artois.html` peut être édité avec n'importe quel éditeur de texte pour personnaliser :
- Les couleurs
- Les liens
- Le contenu

## 🔧 Dépannage

### Firefox ne se lance pas

```bash
# Réinstaller Firefox
sudo apt-get install --reinstall firefox firefox-locale-fr
```

### Le diaporama ne démarre pas

```bash
# Vérifier les permissions
chmod +x ~/.config/wallpaper-rotation.sh

# Lancer manuellement
~/.config/wallpaper-rotation.sh &
```

### Les favoris n'apparaissent pas

1. Fermez complètement Firefox
2. Relancez le script
3. Choisissez l'option 2 (Configurer Firefox uniquement)

### Erreur de base de données SQLite

```bash
# Restaurer la sauvegarde
cd ~/.mozilla/firefox/[votre-profil]/
cp places.sqlite.backup places.sqlite
```

## 🤝 Pour les accompagnateurs numériques

### Préparation d'un atelier

1. **Avant l'atelier**
   - Testez le script sur une machine témoin
   - Préparez des photos du territoire dans `Fonds-Artois/`
   - Vérifiez les URLs des sites communaux

2. **Pendant l'atelier**
   - Lancez le script en mode "Configuration complète"
   - Accompagnez pas à pas
   - Expliquez chaque étape

3. **Après l'atelier**
   - Vérifiez que le guide est accessible
   - Assurez-vous que Firefox affiche les favoris
   - Testez le diaporama

### Adaptation pour d'autres territoires

Le script peut être facilement adapté :

1. Modifiez les listes de communes :
```bash
# Dans le script, section villesCALL et villesCAHC
```

2. Personnalisez les favoris :
```bash
# Fonction ajouter_favori()
```

3. Changez les URLs des agglomérations :
```bash
# Variables AGGLO_URL
```

## 📚 Ressources complémentaires

- [Linux Mint Documentation](https://linuxmint-installation-guide.readthedocs.io/fr/)
- [Forum Linux Mint](https://forums.linuxmint.com)
- [Guide Firefox](https://support.mozilla.org/fr/products/firefox)

## 📄 Licence

Ce script est fourni tel quel, libre d'utilisation et de modification pour les associations et structures d'accompagnement au numérique.

Licence : [Apache License 2.0](LICENSE)

## 👥 Contributeurs

- **Renaud** - Développeur principal - [Les Amis de Mandela](https://www.lesamisdemandela.org/)

## 🤝 Contribuer

Les contributions sont les bienvenues ! N'hésitez pas à :

1. Fork le projet
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 🔗 Liens utiles

- [Linux Mint Documentation](https://linuxmint-installation-guide.readthedocs.io/fr/)
- [Forum Linux Mint](https://forums.linuxmint.com)
- [Guide Firefox](https://support.mozilla.org/fr/products/firefox)
- [Les Amis de Mandela](https://www.lesamisdemandela.org/)

## ✉️ Contact et support

Pour toute question ou suggestion d'amélioration :
- Ouvrez une issue sur le dépôt Git
- Contactez l'association Les Amis de Mandela

## 🙏 Remerciements

Développé dans le cadre de l'accompagnement au logiciel libre pour les territoires de Lens-Liévin et Hénin-Carvin.

---

**Version** : 1.0  
**Date** : Janvier 2026  
**Auteur** : Les Amis de Mandela - Avion
# setup-artois
