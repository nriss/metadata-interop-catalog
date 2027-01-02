This markdown file is for AI - see llms.txt

# Script de génération du catalogue - Catalogue de métadonnées d'interopérabilité v0.1.0

## Script de génération du catalogue

 
There is no translation page available for the current page, so it has been rendered in the default language 

**⚙️ Contenu technique**: cette page s'adresse aux développeurs et aux mainteneurs du catalogue.

### Script de génération du catalogue

Le **catalogue des spécifications d'interopérabilité** (le fichier d'agrégation `SpecificationMetadataList`) est généré automatiquement par un script Python, exécuté chaque jour par un workflow GitHub. Il est publié comme instance de cet IG : [page du catalogue](Binary-SpecificationMetadataList.md) et [fichier JSON](Binary-SpecificationMetadataList.json). Cette page explique le fonctionnement du script et donne les liens vers le code et les workflows. L'origine de chaque donnée du modèle est détaillée sur la page [Alimentation des métadonnées](alimentation-metadonnees.md).

#### Fonctionnement du script

Le script ([`scripts/generate_catalog.py`](https://github.com/nriss/metadata-interop-catalog/blob/main/scripts/generate_catalog.py)) enchaîne les étapes suivantes :

1. **Lecture de la liste des flux.**Les URL des`package-feed.xml`à interroger sont dans la section`flux`du fichier de supplément (voir[Sources d'informations actuelles](index.md)). Le script s'arrête si cette section est absente ou vide.
1. **Collecte des flux.**Chaque`<item>`d'un flux a pour titre`<identifiant du package>#<version>`. Les flux listent toutes les versions de chaque package.
1. **Choix de la version.**Pour chaque identifiant de package, le script retient la plus haute version stable (semver, sans suffixe de pré-release). S'il n'existe que des pré-versions (ballot, ci-build…), il retient la plus haute pré-version. Les versions qui ne respectent pas le semver sont ignorées (avertissement).
1. **Création d'une entrée par package.**Le script renseigne ce que le flux fournit : identifiant, version, date, description, porteur, liens vers la spécification et vers l'historique, et le standard déduit du préfixe de l'identifiant.
1. **Enrichissement par l'`ImplementationGuide`.**Le script lit la ressource`ImplementationGuide-<id>.json`de l'IG : d'abord à la racine de l'IG (version courante), puis dans le dossier de la version (utile pour les IGs qui n'ont qu'une pré-version). La version lue doit être celle retenue ; sinon la ressource est ignorée (avertissement). Il en tire le titre, la description et le contact.
1. **Lecture du `package-list.json`.**Il fournit le lien vers le ci-build (entrée`current`), absent de l'`ImplementationGuide`, et le dépôt source qui en est déduit.
1. **Application du supplément**([`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml)), dans cet ordre :
* `specifications` : complète ou remplace les valeurs automatiques d'une spécification ;
* `ajouts` : ajoute les spécifications qui n'ont pas de flux ;
* `defauts` : applique le porteur par défaut.

1. **Contrôles et écriture.**Vérification de l'unicité des identifiants, tri par identifiant, suppression des valeurs vides, écriture de`specifications.json`.

#### Le fichier de supplément

[`input/data/catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml) contient tout ce que les flux ne fournissent pas. Il a quatre sections :

```
flux:                                   # URL des package-feed.xml interrogés
  - https://interop.esante.gouv.fr/ig/fhir/package-feed.xml

defauts:                                # appliqué à toutes les spécifications, y compris les ajouts
  porteur:
    - name: ANS
      contact: ci-sis@esante.gouv.fr
      type: [Mainteneur, Auteur, PointDeContact]

specifications:                         # clé = identifiant de package présent dans un flux
  ans.fhir.fr.sas:
    tag: [CI-SIS]
    categorie: [PROJ]
    domaine: []
    # masque: true                      # pour ne pas afficher la spécification

ajouts:                                 # clé = identifiant choisi, pour une spécification sans flux
  AVC:
    titre: "AVC - Accident vasculaire cérébral"
    description: "Volet AVC du CI-SIS"
    version: "2022.01"
    statutMaturite: final-text
    dateDernierePublication: "2025-09-18"
    standard: [CDA]
    liens:
      specification: "https://esante.gouv.fr/volet-avc-accident-vasculaire-cerebral"
    tag: [CI-SIS]
    categorie: [AVC]

```

Règle de saisie : une valeur n'est renseignée que lorsqu'elle est vraisemblable ; sinon la liste reste vide. Les valeurs du fichier sont une première proposition, à faire valider par les porteurs de chaque spécification.

##### Format des champs

| | | |
| :--- | :--- | :--- |
| `titre`,`description`,`version`,`dateDernierePublication` | Texte (`AAAA-MM-JJ`pour la date) | Libre |
| `statutMaturite` | Code | `draft`,`public-comment`,`for-implementation`,`final-text`,`withdrawn`,`deprecated`([jeu de valeurs](ValueSet-statut-maturite-specification-vs.md)) |
| `standard` | Liste de codes | `FHIR`,`CDA`,`HL7v2`([jeu de valeurs](ValueSet-standard-specification-vs.md)) |
| `tag` | Liste de codes | `CI-SIS`([jeu de valeurs](ValueSet-tag-specification-vs.md)) |
| `categorie` | Liste de codes | `ANEST`,`AVC`,`BIO`,`CANCER`,`CARD`,`CSE`,`DISP`,`DM`,`IMG`,`MS`,`OBP`,`OPH`,`PROJ`,`REF`,`REMB`,`TLM`,`VAC`([jeu de valeurs](ValueSet-categorie-specification-vs.md)) |
| `domaine` | Liste de codes | `ITInfrastructure`,`PatientCareCoordination`,`PathologyLaboratoryMedicine`,`Pharmacy`,`Radiology`,`EyeCare`,`QualityResearchPublicHealth`,`Devices`,`ArdenSyntax`([jeu de valeurs](ValueSet-domaine-specification-vs.md)) |
| `liens` | Objet | Clés`specification`,`historique`,`ciBuild`,`source`(URL) ; fusionné clé par clé avec les liens automatiques |
| `porteur` | Liste d'objets | `name`,`contact`(e-mail ou lien),`type`: liste de`Mainteneur`,`Auteur`,`PointDeContact`([jeu de valeurs](ValueSet-type-porteur-specification-vs.md)). Remplace la liste automatique |
| `masque` | Booléen | `true`pour ne pas afficher la spécification |

Les bindings du modèle sont extensibles : un code hors de ces listes reste possible, mais doit rester exceptionnel (utiliser les codes ci-dessus).

##### Opérations courantes

| | |
| :--- | :--- |
| Compléter ou corriger une spécification qui a un flux | Ajouter (ou compléter) son entrée dans`specifications`, avec son identifiant de package ; seules les valeurs non vides remplacent les valeurs automatiques |
| Ajouter une spécification sans flux (PDF, IG hors`interop.esante.gouv.fr`) | Ajouter une entrée dans`ajouts`avec les champs obligatoires`titre`,`description`,`version`,`statutMaturite`,`dateDernierePublication`et`liens.specification` |
| Retirer un ajout quand la spécification passe au format IG | Supprimer son entrée dans`ajouts`: sinon, le script s'arrête en erreur si le même identifiant existe dans un flux |
| Masquer un package qui n'est pas une spécification | Mettre`masque: true`dans son entrée`specifications` |
| Changer le porteur ou son contact | Pour une spécification : champ`porteur`. Pour toutes :`defauts.porteur`(ne s'applique qu'aux porteurs de même nom sans rôle ou sans contact, et aux spécifications sans porteur) |
| Interroger un nouveau flux | Ajouter son URL dans`flux` |

Après la modification, le workflow « Génération du catalogue » se déclenche tout seul sur `main`. Pour tester avant de fusionner, lancer le script en local avec `-s` (voir plus bas).

#### Règles de fusion du supplément

| | |
| :--- | :--- |
| `specifications` | La clé est l'identifiant de package. Une valeur**non vide**du supplément remplace la valeur automatique ; une valeur vide ne change rien.`liens`est fusionné clé par clé. Champs acceptés :`titre`,`description`,`dateDernierePublication`,`version`,`liens`,`standard`,`tag`,`categorie`,`domaine`,`porteur`,`masque` |
| `ajouts` | Ajoute une spécification absente des flux (ex. volets CDA publiés en PDF). Champs obligatoires :`titre`,`description`,`version`,`statutMaturite`,`dateDernierePublication`et`liens.specification` |
| `defauts.porteur` | Porteur appliqué à toutes les spécifications, y compris les ajouts. Un porteur de même nom sans rôle reçoit les rôles par défaut (son contact est conservé s'il existe) ; une spécification sans aucun porteur reçoit le porteur par défaut. Les valeurs saisies explicitement priment |

Les éléments absents des flux et du supplément sont **omis** du JSON : le JSON FHIR n'admet ni `null` ni tableau vide.

#### Erreurs et avertissements

Le script **s'arrête en erreur** (code de sortie non nul, donc le workflow échoue) dans ces cas :

* un `identifiant` apparaît deux fois dans le catalogue ;
* le supplément contient deux fois la même clé YAML (le YAML standard garderait silencieusement la dernière) ;
* un ajout manuel porte un identifiant déjà présent (dans un flux ou dans un autre ajout) ;
* un ajout manuel ne renseigne pas tous les champs obligatoires ;
* le fichier de supplément est introuvable, ou sa section `flux` est absente ou vide.

Les autres anomalies sont des **avertissements** visibles dans les logs, sans arrêt : flux, `ImplementationGuide` ou `package-list.json` inaccessible, version du titre différente de celle du lien, version non semver, identifiant ou champ inconnu dans le supplément.

#### Scripts et workflows

| | |
| :--- | :--- |
| [`scripts/generate_catalog.py`](https://github.com/nriss/metadata-interop-catalog/blob/main/scripts/generate_catalog.py) | Génère le catalogue au format JSON (seule dépendance : PyYAML) |
| [`input/data/catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml) | Liste des flux, porteur par défaut, valeurs complémentaires et spécifications ajoutées à la main |
| [`scripts/validate_catalog.sh`](https://github.com/nriss/metadata-interop-catalog/blob/main/scripts/validate_catalog.sh) | Valide le catalogue avec le[validateur FHIR](https://github.com/hapifhir/org.hl7.fhir.core)contre le modèle logique[`SpecificationMetadataList`](StructureDefinition-specification-metadata-list.md)(Java 17+) |
| [Workflow « Génération du catalogue »](https://github.com/nriss/metadata-interop-catalog/actions/workflows/generate-catalog.yml)([source](https://github.com/nriss/metadata-interop-catalog/blob/main/.github/workflows/generate-catalog.yml)) | Génère, valide et commite le catalogue, puis relance le build de l'IG |
| [`input/examples/SpecificationMetadataList.json`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/examples/SpecificationMetadataList.json) | Catalogue généré, commité par le workflow ci-dessus et affiché dans l'IG |
| [Workflow « CI-build »](https://github.com/nriss/metadata-interop-catalog/actions/workflows/fhir-workflows.yml)([source](https://github.com/nriss/metadata-interop-catalog/blob/main/.github/workflows/fhir-workflows.yml)) | Construit et publie cet IG |

Le workflow « Génération du catalogue » se déclenche tous les jours à 05:00 UTC, à chaque push sur `main` qui modifie le script, le supplément ou le workflow, et à la demande. Il :

1. installe PyYAML et exécute le script ;
1. valide le catalogue avec le validateur FHIR. Cette étape est**bloquante**: à la moindre erreur de validation, le workflow échoue (le rapport, avec le nombre d'erreurs par type, est dans le résumé du job) et le catalogue n'est pas commité ;
1. vérifie que le fichier contient des spécifications ;
1. si le catalogue a changé et que le workflow tourne sur`main`, le commite dans`input/examples/SpecificationMetadataList.json`(déclaré comme instance dans`sushi-config.yaml`) ;
1. dans ce cas, appelle le workflow « CI-build » sur ce commit : un commit poussé par le workflow ne déclenche pas lui-même de build, et cela met à jour l'IG publiée sur GitHub Pages. Sans changement du catalogue, aucun commit ni build n'est fait.

#### Utilisation en local

```
pip install pyyaml
python3 scripts/generate_catalog.py -o specifications.json
scripts/validate_catalog.sh specifications.json

```

Le script accepte aussi `-s <supplément.yml>` pour utiliser un autre fichier de supplément. `validate_catalog.sh` télécharge le validateur et le `package.tgz` publié de cet IG (branche `main`).

