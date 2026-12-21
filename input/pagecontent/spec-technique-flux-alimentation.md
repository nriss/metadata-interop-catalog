<div style="padding: 10px 15px; border-radius: 5px; background-color: #f0f0f0; border-left: 4px solid #666; width: 65%">
<b>⚙️ Contenu technique</b> : cette page s'adresse aux développeurs et aux mainteneurs du catalogue.
</div>

### Spécifications techniques du flux d'alimentation

Le **catalogue des spécifications d'interopérabilité** (le fichier d'agrégation `SpecificationMetadataList`) est généré automatiquement à partir des flux `package-feed.xml`, complétés par un fichier de supplément pour les informations qu'ils ne contiennent pas. Le code de génération est dans ce même dépôt.

#### Composants

| Composant | Rôle |
| --- | --- |
| [`scripts/generate_catalog.py`](https://github.com/nriss/metadata-interop-catalog/blob/main/scripts/generate_catalog.py) | Collecte les flux, enrichit chaque spécification, applique le supplément et produit `specifications.json` |
| [`input/data/catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml) | Liste des flux (`flux`), porteur par défaut (`defauts`), valeurs absentes des flux ou à corriger (`specifications`) et spécifications sans flux (`ajouts`) |
| [`scripts/validate_catalog.sh`](https://github.com/nriss/metadata-interop-catalog/blob/main/scripts/validate_catalog.sh) | Valide `specifications.json` avec le validateur FHIR contre le modèle logique `SpecificationMetadataList` |
| [Workflow « Génération du catalogue »](https://github.com/nriss/metadata-interop-catalog/actions/workflows/generate-catalog.yml) | Exécute les étapes ci-dessus tous les jours et publie `specifications.json` sur la branche [`catalog-data`](https://github.com/nriss/metadata-interop-catalog/tree/catalog-data) |

#### Fonctionnement du script

Le script interroge les flux `package-feed.xml` listés dans la section `flux` du supplément (voir [Sources d'informations actuelles](index.html)) et en extrait les informations utiles. Pour chaque spécification, il lit aussi la ressource `ImplementationGuide` de l'IG (par exemple [celle de MSSanté](https://interop.esante.gouv.fr/ig/fhir/mss/ImplementationGuide-ans.fhir.fr.mss.json)) pour le titre, la description et le contact, et son `package-list.json` pour le ci-build. Il alimente ainsi les éléments du modèle logique `SpecificationMetadata` qui peuvent l'être depuis les flux, puis fusionne le résultat avec le supplément.

Le script **s'arrête en erreur** (et le workflow échoue) :

* si un `identifiant` apparaît deux fois dans le catalogue, y compris par une clé dupliquée dans le supplément ou un ajout déjà présent dans les flux ;
* si la section `flux` du supplément est absente ou vide ;
* si un ajout manuel ne renseigne pas tous les champs obligatoires.

Le workflow échoue aussi si `specifications.json` n'est pas conforme au modèle logique selon le validateur FHIR ; dans ce cas, le fichier n'est pas publié.

La liste détaillée de ce qui est obtenu des flux et de ce qui reste à saisir dans le supplément est sur la page [Données manquantes dans les package-feed](donnees-manquantes.html).

#### Utilisation en local

```bash
pip install pyyaml
python3 scripts/generate_catalog.py -o specifications.json
scripts/validate_catalog.sh specifications.json   # java 17+ requis
```
