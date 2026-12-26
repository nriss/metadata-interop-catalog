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

#### Règles de fusion du supplément

| | |
| :--- | :--- |
| `specifications` | La clé est l'identifiant de package. Une valeur**non vide**du supplément remplace la valeur automatique ; une valeur vide ne change rien.`liens`est fusionné clé par clé. Champs acceptés :`titre`,`description`,`dateDernierePublication`,`version`,`liens`,`standard`,`tag`,`categorie`,`domaine`,`porteur`,`masque` |
| `ajouts` | Ajoute une spécification absente des flux (ex. volets CDA publiés en PDF). Champs obligatoires :`titre`,`description`,`version`,`dateDernierePublication`et`liens.specification` |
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

