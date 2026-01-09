# Liste des Communes - Territoires Artois

## Communauté d'Agglomération de Lens-Liévin (CALL)

**36 communes**

### Communes principales avec sites web connus

| Commune | Site web | Code postal |
|---------|----------|-------------|
| Lens | https://www.villedelens.fr | 62300 |
| Liévin | https://www.lievin.fr | 62800 |
| Avion | https://www.ville-avion.fr | 62210 |
| Harnes | https://www.ville-harnes.fr | 62440 |
| Méricourt | https://www.mairie-mericourt.fr | 62680 |
| Sallaumines | https://www.ville-sallaumines.fr | 62430 |
| Fouquières-lès-Lens | https://fouquieres.fr/ | 62740 |
| Noyelles-Godault | https://www.noyelles-godault.fr | 62950 |
| Billy-Montigny | https://www.billy-montigny.fr | 62420 |
| Bully-les-Mines | https://www.bullylesmines.fr | 62160 |
| Vendin-le-Vieil | https://www.vendinlevieil.fr | 62880 |
| Loison-sous-Lens | https://www.loison-sous-lens.fr | 62218 |
| Éleu-dit-Leauwette | https://www.eleu-dit-leauwette.fr | 62300 |
| Givenchy-en-Gohelle | https://www.givenchy-en-gohelle.fr | 62580 |

### Autres communes de la CALL

- Ablain-Saint-Nazaire (62153)
- Aix-Noulette (62160)
- Angres (62143)
- Annay (62880)
- Beuvry (62660)
- Bouvigny-Boyeffles (62172)
- Bois-Bernard (62320)
- Carency (62144)
- Estevelles (62880)
- Grenay (62160)
- Haisnes (62138)
- Hulluch (62410)
- Loos-en-Gohelle (62750)
- Mazingarbe (62670)
- Pont-à-Vendin (62880)
- Servins (62530)
| Souchez (62153)
- Vimy (62580)
- Villers-au-Bois (62144)
- Wingles (62410)
- Vermelles (62980)

**Site de l'agglomération** : https://www.agglo-lenslievin.fr

---

## Communauté d'Agglomération d'Hénin-Carvin (CAHC)

**14 communes**

### Communes principales avec sites web connus

| Commune | Site web | Code postal |
|---------|----------|-------------|
| Hénin-Beaumont | https://www.henin-beaumont.fr | 62110 |
| Carvin | https://www.carvin.fr | 62220 |
| Oignies | https://www.oignies.fr | 62590 |
| Courrières | https://www.ville-courrieres.fr | 62710 |
| Dourges | https://www.dourges.fr | 62119 |
| Libercourt | https://www.ville-libercourt.fr | 62820 |
| Leforest | https://www.ville-leforest.fr | 62790 |

### Autres communes de la CAHC

- Drocourt (62320)
- Évin-Malmaison (62141)
- Harnes (62440) - *commune liée*
- Montigny-en-Gohelle (62640)
- Noyelles-Godault (62950) - *commune liée*
- Rouvroy (62320)
- Billy-Montigny (62420) - *commune liée*

**Site de l'agglomération** : https://www.agglo-henincarvin.fr

---

## Services d'Accès aux Droits

### Services nationaux adaptés au Pas-de-Calais

| Service | URL | Description |
|---------|-----|-------------|
| CAF du Pas-de-Calais | https://www.caf.fr/allocataires/caf-du-pas-de-calais | Allocations familiales |
| CPAM - Ameli | https://www.ameli.fr | Assurance maladie |
| France Travail | https://www.francetravail.fr | Emploi et formation |
| CARSAT Nord-Picardie | https://www.carsat-nordpicardie.fr | Retraite et santé au travail |
| Service-Public.fr | https://www.service-public.fr | Démarches administratives |
| Impôts - Particuliers | https://www.impots.gouv.fr | Déclaration et paiement |
| MSA | https://www.msa.fr | Sécurité sociale agricole |
| MDPH 62 | https://www.mdph62.fr | Maison départementale du handicap |
| Mon compte formation | https://www.moncompteformation.gouv.fr | Formation professionnelle |
| Mes droits sociaux | https://www.mesdroitssociaux.gouv.fr | Estimation des droits |

### Services départementaux (Pas-de-Calais - 62)

| Service | URL | Description |
|---------|-----|-------------|
| Conseil Départemental 62 | https://www.pasdecalais.fr | Services départementaux |
| Préfecture Pas-de-Calais | https://www.pas-de-calais.gouv.fr | Services de l'État |
| CPAM Arras | https://www.ameli.fr/pas-de-calais | Antenne locale |

### Autres services utiles

| Service | URL | Description |
|---------|-----|-------------|
| Solidarité Logement | https://www.pasdecalais.fr/Solidarite/Logement | Aide au logement |
| Mission Locale | https://www.unml.info | Accompagnement des jeunes |
| CCAS | (site de votre commune) | Centre Communal d'Action Sociale |
| Point Justice | https://www.justice.fr/recherche/annuaires | Accès au droit |

---

## Notes pour l'adaptation du script

### Ajout de communes

Pour ajouter une commune dans le script `setup-artois.sh`, modifiez les tableaux :

```bash
const villesCALL = [
    { name: "Nouvelle Commune", url: "https://...", img: "photo.jpg" },
    // ...
];
```

### Vérification des URLs

Avant de déployer le script, vérifiez que toutes les URLs sont valides :

```bash
# Test rapide avec curl
curl -I https://www.villedelens.fr
```

### Maintenance

- Vérifier les URLs tous les 6 mois
- Mettre à jour les sites qui changent d'adresse
- Ajouter les nouvelles communes en cas de fusion

---

## Ressources pour les photos du territoire

### Sources libres de droits

1. **Wikimedia Commons**
   - Recherche : "Lens France", "Liévin France", etc.
   - URL : https://commons.wikimedia.org

2. **Sites des mairies**
   - Section "Galerie photos" ou "Patrimoine"
   - Demander l'autorisation pour usage associatif

3. **Archives départementales**
   - Photos historiques du bassin minier
   - URL : https://www.archivespasdecalais.fr

4. **Mission Bassin Minier**
   - Photos du patrimoine UNESCO
   - URL : https://www.missionbassinminier.org

### Format recommandé pour les photos

- Format : JPEG
- Résolution : 1920x1080 minimum (Full HD)
- Poids : < 2 Mo par photo
- Nommage : nom-commune.jpg (ex: lens.jpg, avion.jpg)

---

## Contact et contributions

Ce document peut être enrichi par la communauté.

Pour contribuer :
1. Vérifiez les informations existantes
2. Ajoutez les communes manquantes
3. Mettez à jour les URLs obsolètes
4. Ajoutez des services pertinents

---

**Dernière mise à jour** : Janvier 2026  
**Maintenu par** : Les Amis de Mandela - Avion
