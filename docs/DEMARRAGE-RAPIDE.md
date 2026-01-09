# 🚀 DÉMARRAGE RAPIDE - Configuration Artois

## Installation en 3 étapes

### Étape 1 : Télécharger
- Téléchargez le fichier `configuration-artois-pack.zip`
- Décompressez-le sur le Bureau ou dans un dossier

### Étape 2 : Installer
Ouvrez un terminal et exécutez :
```bash
cd ~/Téléchargements  # ou le dossier où vous avez décompressé
chmod +x install.sh
./install.sh
```

### Étape 3 : Configurer
- Double-cliquez sur l'icône "Configuration Artois" sur votre Bureau
- Suivez les instructions à l'écran
- Choisissez l'option 1 "Configuration complète" pour les débutants

## Que fait ce pack ?

✅ **Configure Firefox** avec vos favoris locaux
✅ **Ajoute les services** CAF, CPAM, France Travail, etc.
✅ **Installe un diaporama** de photos du territoire
✅ **Crée un portail** local pour accéder à vos services
✅ **Génère un guide** utilisateur complet

## Contenu du pack

- `install.sh` - Script d'installation
- `setup-artois.sh` - Script de configuration principal
- `test-config.sh` - Script de test
- `index.html` - Portail web local
- `README.md` - Documentation complète
- `COMMUNES.md` - Liste des communes et services

## Besoin d'aide ?

1. **Problème d'installation ?**
   - Vérifiez que les scripts sont exécutables : `chmod +x *.sh`
   - Lancez le script avec bash : `bash install.sh`

2. **Firefox ne se configure pas ?**
   - Lancez Firefox une fois avant d'exécuter le script
   - Redémarrez votre ordinateur et réessayez

3. **Questions ou bugs ?**
   - Consultez le fichier README.md pour plus de détails
   - Contactez votre accompagnateur numérique

## Pour les accompagnateurs

### Déploiement en atelier

1. **Préparation** (avant l'atelier)
   - Copiez le pack sur plusieurs clés USB
   - Testez sur une machine témoin
   - Préparez des photos locales dans `Fonds-Artois/`

2. **Pendant l'atelier**
   - Distribuez les clés USB
   - Guidez l'installation étape par étape
   - Vérifiez avec `test-config.sh`

3. **Après l'atelier**
   - Assurez-vous que le guide est accessible
   - Vérifiez les favoris Firefox
   - Testez le diaporama

### Personnalisation

Pour adapter à d'autres territoires, modifiez :
- Les listes de communes dans `setup-artois.sh`
- Les URLs des agglomérations
- Le fichier `index.html` pour le portail

## Licence

Libre d'utilisation et de modification pour les associations
et structures d'accompagnement au numérique.

---

**Version** : 1.0
**Date** : Janvier 2026  
**Contact** : Les Amis de Mandela - Avion
