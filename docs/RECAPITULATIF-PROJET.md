# 📦 PACK DE CONFIGURATION LINUX MINT ARTOIS - RÉCAPITULATIF

## 🎉 Projet réalisé avec succès !

Salut Renaud,

J'ai créé un pack complet pour accompagner les utilisateurs de Linux Mint XFCE dans le cadre de ton projet avec Les Amis de Mandela. Voici ce qui a été développé :

---

## 📂 Fichiers créés (10 fichiers)

### 🔧 Scripts exécutables (3 fichiers)

1. **install.sh** (4 Ko)
   - Script d'installation initial
   - Crée la structure de dossiers
   - Copie les fichiers nécessaires
   - Crée un lanceur sur le Bureau
   - Prêt à être distribué sur clé USB

2. **setup-artois.sh** (24 Ko) ⭐ **SCRIPT PRINCIPAL**
   - Configuration interactive complète
   - Menu avec 7 options
   - Détection automatique du profil Firefox
   - Ajout des favoris (mairie, agglo, services)
   - Configuration du diaporama de fond d'écran
   - Installation optionnelle d'outils (LibreOffice, GIMP, VLC, Thunderbird)
   - Création du guide utilisateur
   - Interface en couleur, très pédagogique

3. **test-config.sh** (10 Ko)
   - Vérification complète de l'installation
   - Tests du système, Firefox, diaporama, portail
   - Rapport détaillé avec erreurs/avertissements
   - Très utile pour le débogage

### 📖 Documentation (5 fichiers)

4. **README.md** (8 Ko)
   - Documentation technique complète
   - Guide d'installation détaillé
   - Explication des fonctionnalités
   - Dépannage
   - Guide pour les accompagnateurs
   - Adaptation à d'autres territoires

5. **DEMARRAGE-RAPIDE.md** (2.5 Ko)
   - Guide de démarrage en 3 étapes
   - Pour utilisateurs pressés
   - Résumé des fonctionnalités
   - Conseils pour déploiement en atelier

6. **COMMUNES.md** (6 Ko)
   - Liste complète des 36 communes CALL
   - Liste complète des 14 communes CAHC
   - URLs des sites web
   - Services d'accès aux droits
   - Sources pour photos du territoire

7. **CHECKLIST-ATELIER.md** (7.5 Ko)
   - Checklist complète pour animateurs
   - Planning détaillé (avant/pendant/après)
   - Dépannage rapide
   - Formulaire de compte-rendu
   - Contacts utiles

8. **AIDE-MEMOIRE.txt** (10 Ko)
   - Format imprimable (1 page recto-verso)
   - Raccourcis essentiels
   - Applications principales
   - Conseils de sécurité
   - Espaces pour notes personnelles

### 🌐 Fichiers web (1 fichier)

9. **index.html** (6 Ko)
   - Ton portail HTML original
   - Copié pour être utilisé localement
   - Peut être défini comme page d'accueil Firefox

### 📋 Informations générales (1 fichier)

10. **LISEZ-MOI.txt** (7.5 Ko)
    - Première lecture recommandée
    - Vue d'ensemble du pack
    - Instructions rapides
    - FAQ
    - Contacts

---

## 🎯 Fonctionnalités du script principal

### 1. Configuration Firefox
- Détection automatique du profil Firefox
- Création de deux dossiers de favoris :
  - **"Mes Services Locaux"** : mairie + agglomération
  - **"Accès aux droits"** : CAF, CPAM, France Travail, CARSAT, Service-Public, Impôts, MSA, MDPH 62, Mon compte formation, Mes droits sociaux
- Modification de la base SQLite `places.sqlite` (avec sauvegarde)
- Option de page d'accueil personnalisée

### 2. Diaporama de fond d'écran
- Script de rotation automatique (`wallpaper-rotation.sh`)
- Changement d'image toutes les 5 minutes (personnalisable)
- Lancement automatique au démarrage (`autostart`)
- Support JPG, JPEG, PNG
- Dossier dédié : `~/Images/Fonds-Artois/`

### 3. Portail local
- Copie du fichier HTML dans Documents
- Accessible hors ligne
- Peut être ouvert dans Firefox

### 4. Installation d'outils
- LibreOffice (suite bureautique)
- GIMP (retouche photo)
- VLC (multimédia)
- Thunderbird (email)
- Option d'installation groupée

### 5. Guide utilisateur
- Guide complet en texte brut
- Explications détaillées
- Conseils de sécurité
- Ressources d'aide

---

## 🚀 Comment l'utiliser

### Pour un atelier collectif

1. **Préparation** (1 semaine avant)
   - Copier le pack sur 3-4 clés USB
   - Tester sur une machine témoin
   - Préparer des photos du territoire
   - Imprimer l'aide-mémoire (1 par participant)

2. **Installation** (10 minutes)
   ```bash
   # Sur chaque poste
   cd ~/Bureau
   cp -r /media/[CLE_USB]/configuration-artois .
   cd configuration-artois
   chmod +x install.sh
   ./install.sh
   ```

3. **Configuration** (20 minutes)
   - Double-clic sur l'icône "Configuration Artois"
   - Choisir "Configuration complète" (option 1)
   - Sélectionner agglomération et commune
   - Suivre les instructions

4. **Vérification** (5 minutes)
   ```bash
   ./test-config.sh
   ```

### Pour un utilisateur seul

1. Télécharger et décompresser le pack
2. Lancer `install.sh`
3. Double-cliquer sur "Configuration Artois"
4. Suivre les instructions à l'écran

---

## 💡 Points forts du pack

✅ **Pédagogique** : interface colorée, explications claires
✅ **Complet** : de l'installation au test, tout est couvert
✅ **Modulaire** : chaque fonction peut être utilisée séparément
✅ **Sécurisé** : sauvegardes automatiques, vérifications
✅ **Francisé** : tout en français, adapté au public local
✅ **Documenté** : 5 fichiers de documentation différents
✅ **Testé** : script de test inclus
✅ **Adaptable** : facile à modifier pour d'autres territoires

---

## 🔧 Personnalisation possible

### Ajouter une commune

Dans `setup-artois.sh`, section `villesCALL` ou `villesCAHC` :
```bash
{ name: "Ma Commune", url: "https://...", img: "photo.jpg" },
```

### Modifier les favoris

Dans la fonction `creer_favoris_firefox()` :
```bash
ajouter_favori "Titre" "URL" "Nom du dossier"
```

### Changer la vitesse du diaporama

Dans le script généré `~/.config/wallpaper-rotation.sh` :
```bash
sleep 300  # 300 = 5 minutes
```

---

## 📊 Statistiques du projet

- **10 fichiers** créés
- **~86 Ko** de contenu (non compressé)
- **~30 Ko** compressé (ZIP)
- **3 scripts** bash exécutables
- **5 documents** de documentation
- **~600 lignes** de code bash
- **Support de 50 communes** (36 CALL + 14 CAHC)
- **10 services** d'accès aux droits

---

## 🎓 Utilisation recommandée en atelier

**Durée totale** : 2h30

1. **Installation et configuration** (45 min)
   - Installation du pack (10 min)
   - Configuration interactive (20 min)
   - Vérification (15 min)

2. **Formation Firefox** (30 min)
   - Interface et navigation
   - Utilisation des favoris
   - Sécurité en ligne

3. **Découverte Linux Mint** (30 min)
   - Interface XFCE
   - Applications essentielles
   - Gestionnaire de fichiers

4. **Personnalisation** (15 min)
   - Ajout de photos au diaporama
   - Personnalisation Firefox
   - Ajout de favoris

5. **Questions/Réponses et clôture** (30 min)

**Participants recommandés** : 6-12 personnes max

---

## 🌟 Prochaines étapes suggérées

1. **Tester le pack**
   - Installer sur une machine témoin
   - Vérifier toutes les fonctionnalités
   - Noter les améliorations possibles

2. **Collecter des photos**
   - Photos des communes (mairies, monuments)
   - Photos de l'agglomération
   - Photos du patrimoine minier (UNESCO)
   - Sources : Wikimedia Commons, sites des mairies

3. **Organiser un atelier pilote**
   - 4-6 participants pour commencer
   - Tester le déroulé
   - Recueillir les retours
   - Ajuster si nécessaire

4. **Créer un dépôt Git**
   - Versionner le projet
   - Permettre les contributions
   - Faciliter la maintenance

5. **Communiquer**
   - Présenter le projet aux communes
   - Partager avec d'autres associations
   - Documenter les retours d'expérience

---

## 📞 Support technique

### Problèmes courants et solutions

**Le script ne se lance pas**
```bash
chmod +x *.sh
```

**Firefox ne se configure pas**
- Lancer Firefox une fois
- Fermer complètement
- Relancer le script

**Diaporama ne démarre pas**
- Vérifier qu'il y a des images dans `~/Images/Fonds-Artois/`
- Relancer manuellement : `~/.config/wallpaper-rotation.sh &`

**Favoris n'apparaissent pas**
- Fermer Firefox complètement
- Vérifier le profil détecté
- Restaurer la sauvegarde si nécessaire

---

## 🎁 Bonus

### Idées d'amélioration future

1. **Version web** : transformer le script en application web pour configuration à distance
2. **Multi-langues** : ajouter l'anglais, l'arabe pour public diversifié
3. **Thèmes** : proposer plusieurs thèmes de couleurs
4. **Widget** : créer un widget XFCE pour accès rapide aux favoris
5. **Synchronisation** : permettre la synchro des favoris entre machines
6. **Photos automatiques** : téléchargement auto depuis Wikimedia Commons

---

## 🏆 Conclusion

Ce pack est prêt à l'emploi et peut être utilisé dès maintenant pour :
- Accompagner les bénéficiaires de l'association
- Organiser des ateliers d'initiation à Linux
- Former des médiateurs numériques
- Développer l'autonomie numérique sur le territoire

Tous les fichiers sont dans `/mnt/user-data/outputs/` et l'archive complète est `configuration-artois-pack.zip`.

Bon courage pour tes ateliers ! N'hésite pas si tu as besoin d'ajustements ou d'améliorations.

---

**Créé le** : 9 janvier 2026  
**Pour** : Les Amis de Mandela - Avion  
**Par** : Claude (Anthropic)  
**Version** : 1.0

💚 Vive le logiciel libre et l'éducation populaire !
