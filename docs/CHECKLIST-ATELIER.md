# ✅ CHECKLIST ATELIER - Installation Linux Mint Artois

## 📋 Avant l'atelier (1 semaine avant)

### Matériel
- [ ] Clés USB préparées (au moins 3-4)
- [ ] Pack de configuration copié sur les clés
- [ ] Photos du territoire ajoutées dans le dossier `Fonds-Artois/`
- [ ] Ordinateurs de test disponibles
- [ ] Connexion Internet fonctionnelle dans la salle

### Documentation
- [ ] Imprimer le guide de démarrage rapide (1 par participant)
- [ ] Préparer un diaporama de présentation (optionnel)
- [ ] Liste des sites web des communes à jour
- [ ] Coordonnées des services locaux (CAF, CPAM, etc.)

### Tests préalables
- [ ] Tester l'installation complète sur une machine témoin
- [ ] Vérifier que Firefox se configure correctement
- [ ] Tester le diaporama de fonds d'écran
- [ ] Vérifier l'accès aux sites web (CAF, mairies, etc.)
- [ ] Exécuter `test-config.sh` avec succès

---

## 📅 Le jour de l'atelier

### Installation (30-45 minutes)

#### Étape 1 : Accueil (5 min)
- [ ] Présentation de l'atelier et des objectifs
- [ ] Tour de table : expérience avec Linux
- [ ] Distribution de la documentation papier

#### Étape 2 : Préparation (10 min)
- [ ] Vérifier que tous les ordinateurs démarrent sur Linux Mint
- [ ] Distribuer les clés USB
- [ ] Ouvrir un terminal sur chaque poste
- [ ] Expliquer brièvement le terminal

#### Étape 3 : Installation collective (15 min)
**Projeter les commandes au tableau**

1. Copier les fichiers
```bash
cd ~/Bureau
cp -r /media/[NOM_CLE_USB]/configuration-artois .
cd configuration-artois
```

2. Lancer l'installation
```bash
chmod +x install.sh
./install.sh
```

3. Vérifications
- [ ] L'icône "Configuration Artois" apparaît sur le Bureau
- [ ] Le dossier "Configuration-Artois" est créé
- [ ] Pas de messages d'erreur

#### Étape 4 : Configuration personnalisée (20 min)

**Double-clic sur "Configuration Artois"**

Pour chaque participant :
- [ ] Choix de l'agglomération (Lens-Liévin ou Hénin-Carvin)
- [ ] Sélection de la commune de résidence
- [ ] Saisie de l'URL de la mairie (aider si besoin)
- [ ] Configuration de la page d'accueil (recommander Oui)
- [ ] Choix du mode de fond d'écran
- [ ] Installation des outils complémentaires (recommander option 5)
- [ ] Création du guide utilisateur

### Vérification post-installation (15 minutes)

#### Pour chaque participant :
- [ ] Lancer Firefox et vérifier les favoris
  - Dossier "Mes Services Locaux" présent ?
  - Dossier "Accès aux droits" présent ?
  - Sites accessibles (tester 2-3 liens) ?
- [ ] Vérifier le fond d'écran
  - Change-t-il automatiquement ?
  - Les images sont-elles appropriées ?
- [ ] Ouvrir le guide utilisateur
  - Fichier lisible ?
  - Contenu compréhensible ?

#### Test global
- [ ] Exécuter `test-config.sh` sur 2-3 postes
- [ ] Noter les erreurs éventuelles
- [ ] Corriger les problèmes identifiés

---

## 🎓 Formation Firefox (30 minutes)

### Bases de Firefox
- [ ] Présenter l'interface (barre d'adresse, favoris, onglets)
- [ ] Montrer comment accéder aux favoris
  - Raccourci Ctrl+Shift+B pour afficher la barre
  - Menu favoris
- [ ] Expliquer les onglets (Ctrl+T pour nouveau)
- [ ] Montrer la page d'accueil personnalisée

### Navigation pratique
- [ ] Ouvrir le site de leur mairie depuis les favoris
- [ ] Accéder au site de la CAF
- [ ] Faire une recherche sur Internet
- [ ] Télécharger un document (PDF par exemple)

### Sécurité
- [ ] Ne jamais donner ses identifiants
- [ ] Vérifier le cadenas (HTTPS)
- [ ] Se méfier des emails suspects
- [ ] Utiliser des mots de passe différents

---

## 💻 Découverte de Linux Mint (30 minutes)

### Interface XFCE
- [ ] Menu principal (équivalent du menu Démarrer)
- [ ] Barre des tâches
- [ ] Gestionnaire de fichiers (Thunar)
- [ ] Zone de notification

### Applications essentielles
- [ ] Firefox (déjà vu)
- [ ] LibreOffice Writer (traitement de texte)
- [ ] Gestionnaire de fichiers (organisation)
- [ ] Gestionnaire de logiciels (installation d'applications)

### Organisation des fichiers
- [ ] Dossier Documents
- [ ] Dossier Téléchargements
- [ ] Dossier Images (avec Fonds-Artois)
- [ ] Bureau

---

## 🎨 Personnalisation (15 minutes - optionnel)

### Fond d'écran
- [ ] Ajouter des photos personnelles dans `Images/Fonds-Artois/`
- [ ] Modifier la vitesse du diaporama (`.config/wallpaper-rotation.sh`)
- [ ] Définir un fond d'écran fixe si souhaité

### Firefox
- [ ] Ajouter des favoris supplémentaires
- [ ] Modifier la page d'accueil si souhaité
- [ ] Installer une extension (uBlock Origin recommandé)

---

## 📝 Clôture de l'atelier (15 minutes)

### Questions/Réponses
- [ ] Répondre aux questions
- [ ] Noter les difficultés rencontrées
- [ ] Recueillir les suggestions

### Ressources
- [ ] Remettre la liste des prochains ateliers
- [ ] Donner les contacts pour le support
- [ ] Expliquer où trouver le guide utilisateur

### Suivi
- [ ] Proposer un atelier de suivi dans 2-3 semaines
- [ ] Créer un groupe de discussion (WhatsApp, Signal, etc.)
- [ ] Distribuer des aide-mémoires

---

## 🔧 Dépannage rapide

### Problèmes courants

| Problème | Solution rapide |
|----------|----------------|
| Script ne se lance pas | `chmod +x *.sh` puis relancer |
| Firefox ne trouve pas les favoris | Fermer Firefox complètement, relancer le script |
| Diaporama ne fonctionne pas | Vérifier les images dans `~/Images/Fonds-Artois/` |
| Pas d'icône sur le Bureau | Exécuter `install.sh` à nouveau |
| Messages d'erreur SQL | Sauvegarder `places.sqlite`, relancer la config |

### Commandes utiles

```bash
# Vérifier la configuration
~/Bureau/Configuration-Artois/test-config.sh

# Réinstaller proprement
rm -rf ~/Bureau/Configuration-Artois
./install.sh

# Voir les processus Firefox
ps aux | grep firefox

# Arrêter Firefox
pkill firefox
```

---

## 📊 Après l'atelier

### Compte-rendu
- [ ] Nombre de participants : ______
- [ ] Installations réussies : ______
- [ ] Problèmes rencontrés :
  - _________________________________
  - _________________________________
  - _________________________________
- [ ] Points positifs :
  - _________________________________
  - _________________________________
- [ ] Améliorations à apporter :
  - _________________________________
  - _________________________________

### Suivi
- [ ] Envoyer un email récapitulatif aux participants
- [ ] Partager les ressources complémentaires
- [ ] Planifier le prochain atelier
- [ ] Mettre à jour la documentation si nécessaire

---

## 📞 Contacts utiles

### Support technique
- Association : ___________________________
- Téléphone : ____________________________
- Email : ________________________________

### Ressources en ligne
- Forum Linux Mint : https://forums.linuxmint.com
- Documentation : https://linuxmint-installation-guide.readthedocs.io/fr/

### Services locaux
- CAF : 0810 25 62 10
- CPAM : 36 46
- France Travail : 3949

---

**Notes personnelles** :

_____________________________________________________________________

_____________________________________________________________________

_____________________________________________________________________

_____________________________________________________________________

_____________________________________________________________________

---

**Version** : 1.0  
**Créé par** : Les Amis de Mandela - Avion  
**Date** : Janvier 2026
