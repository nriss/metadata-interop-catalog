This markdown file is for AI - see llms.txt

# Alimentation des métadonnées - Catalogue de métadonnées d'interopérabilité v0.1.0

## Alimentation des métadonnées

 
There is no translation page available for the current page, so it has been rendered in the default language 

**⚙️ Contenu technique**: cette page s'adresse aux développeurs et aux mainteneurs du catalogue.

### Alimentation des métadonnées

Cette page recense, pour chaque élément du modèle logique [`SpecificationMetadata`](StructureDefinition-specification-metadata.md), d'où vient la valeur dans le [catalogue généré](Binary-SpecificationMetadataList.md), ce qui reste à compléter et les points d'attention constatés. Le fonctionnement du [script de génération](script.md) y est détaillé.

#### Les sources, par ordre d'application

Chaque valeur est d'abord fournie par une source automatique, puis éventuellement remplacée par la suivante :

1. **Le flux `package-feed.xml`**: une entrée par version de chaque package. Il fournit uniquement`title`(`<identifiant du package>#<version>`),`description`,`link`(vers`package.tgz`),`dc:creator`,`pubDate`,`fhir:version`,`fhir:kind`et`fhir:details`. Les flux listent**toutes les versions**de chaque package ; le script ne retient que la dernière version stable (à défaut, la dernière pré-version : ballot, snapshot…).
1. **La ressource `ImplementationGuide`**de l'IG ([exemple : mss](https://interop.esante.gouv.fr/ig/fhir/mss/ImplementationGuide-ans.fhir.fr.mss.json)), lue pour`title`,`description`,`contact`et`date`. Pour les IGs sans version stable, elle est lue dans le dossier de la version, ex.`…/0.1.0-ballot/`.
1. **Le `package-list.json`**de l'IG ([exemple](https://interop.esante.gouv.fr/ig/fhir/mss/package-list.json)), lu uniquement pour le ci-build, absent de l'`ImplementationGuide`. Son champ`category`(« Clinical Documents », « Care Planning »…) est la catégorie du registre HL7 : il ne correspond ni aux codes de`categorie`ni à ceux de`domaine`et n'est**pas repris**.
1. **Le fichier de supplément**[`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml): informations absentes des sources précédentes, corrections ponctuelles (section`specifications`), porteur par défaut (`defauts`) et spécifications sans flux (`ajouts`). Une valeur non vide du supplément remplace la valeur automatique.

Les éléments absents de toutes les sources sont **omis** du JSON (pas de `null` ni de tableau vide, que le JSON FHIR n'admet pas).

#### Correspondance et manques, élément par élément

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| `identifiant` | 1..1 | Renseigné | Partie du`title`avant`#` |   |
| `version` | 1..1 | Renseigné | Partie du`title`après`#` |   |
| `dateDernierePublication` | 1..1 | Renseigné | `pubDate`de l'item retenu, au format AAAA-MM-JJ ; à défaut,`date`de l'`ImplementationGuide` |   |
| `description` | 1..1 | Renseigné, à vérifier | `description`de la ressource`ImplementationGuide`, à défaut`description`du flux ; le supplément la remplace si elle y est renseignée. Texte technique de l'IG, pas toujours rédigé pour un lecteur non technique | Descriptions rédigées, courtes et valables d'une version à l'autre |
| `liens.specification` | 1..1 | Renseigné | `link`sans`/<version>/package.tgz`, soit l'URL de la dernière version sans numéro de version |   |
| `standard` | 0..* | Partiel | Déduit du préfixe de l'identifiant :`ans.fhir.fr.`→ FHIR,`ans.cda.fr.`→ CDA,`ans.hl7v2.fr.`→ HL7v2 | Les identifiants`ans.fr.*`(modèles métier, terminologies, documentation, doctrine, NOS, MOS, PDLGC, sécurisation du transport) ne permettent pas de déduire le standard |
| `porteur[].name` | 1..* | Partiel | `dc:creator`(aujourd'hui « ANS » pour tous les items). Sans`dc:creator`, nom du contact de l'`ImplementationGuide`(ou son`publisher`) si un contact existe ; à défaut, porteur par défaut du supplément (ANS). Le supplément peut remplacer la liste des porteurs | Vérifier le porteur réel de chaque spécification (InteropSanté, HL7 Europe, etc.) |
| `porteur[].type` | 1..* | Défaut (supplément) | Aucune information dans les flux. Section`defauts.porteur`du supplément : ANS est`Mainteneur`,`Auteur`et`PointDeContact`pour toutes les spécifications (un porteur de même nom sans rôle reçoit ces rôles) | Rôles réels de chaque spécification quand ils diffèrent (valeur saisie dans le supplément) |
| `porteur[].contact` | 0..1 | Partiel | E-mail s'il existe dans`contact[].telecom`de l'`ImplementationGuide`, sinon le premier lien ; appliqué à chaque porteur. Le porteur par défaut du supplément (contact`ci-sis@esante.gouv.fr`) ne fournit un contact que si le porteur n'en a pas : il s'applique donc aux spécifications ajoutées à la main, et aux IGs sans contact dans leur`ImplementationGuide`. Au 21/12/2026, seul l'IG Annuaire a un e-mail ; les autres ont la page générique`https://esante.gouv.fr`. Le contact de l'IG ePrescription, qui liste aussi l'ANS et l'adresse du service client Annuaire, est remplacé dans le supplément par celui d'InteropSanté | E-mail ou page de contact propre à chaque spécification |
| `statutMaturite` | 1..1 | Renseigné | Label de publication de la version retenue dans le`package-list.json`de l'IG, converti en statut du CI-SIS :`ci-build`→`draft`,`ballot`→`public-comment`,`trial-use`et`normative+trial-use`→`for-implementation`,`release`,`update`et`final-text`→`final-text`,`withdrawn`→`withdrawn`. Pour les spécifications ajoutées à la main : valeur saisie dans le supplément (champ obligatoire),`final-text`pour les volets « Validé » de l'espace de publication | Vérifier les correspondances (notamment`release`et`normative+trial-use`) et le statut des spécifications ajoutées à la main |
| `titre` | 1..1 | Renseigné | `title`de la ressource`ImplementationGuide` |   |
| `liens.historique` | 0..1 | Renseigné | `<liens.specification>history.html`: page d'historique standard de tout IG publié (ex.[mss](https://interop.esante.gouv.fr/ig/fhir/mss/history.html)) ; les 32 URLs répondaient en HTTP 200 au 21/12/2026 |   |
| `liens.ciBuild` | 0..1 | Renseigné | Absent de l'`ImplementationGuide`:`path`de l'entrée`current`du`package-list.json` |   |
| `liens.source` | 0..1 | Renseigné, à vérifier | **Déduit**de l'URL du ci-build (`package-list.json`)`https://<org>.github.io/<repo>/…`→`https://github.com/<org>/<repo>`. Faux si l'IG est un sous-dossier d'un dépôt (ex.`sas`: dépôt`IG-fhir`) | Confirmer l'URL du dépôt de chaque spécification |
| `tag` | 0..* | Partiel (supplément) | Aucune information dans les flux. Première proposition dans[`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml), fusionnée par le script ; liste vide quand rien de vraisemblable | Validation par les porteurs et complétion : Rattachement à un ensemble de référence (ex. CI-SIS) |
| `categorie` | 0..* | Partiel (supplément) | Aucune information dans les flux. Première proposition dans[`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml), fusionnée par le script ; liste vide quand rien de vraisemblable | Validation par les porteurs et complétion : Catégories métier (Biologie, Imagerie, Vaccination, etc.) |
| `domaine` | 0..* | Partiel (supplément) | Aucune information dans les flux. Première proposition dans[`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml), fusionnée par le script ; liste vide quand rien de vraisemblable | Validation par les porteurs et complétion : Domaines HL7 ou IHE |
| `masque` | 0..1 | Partiel (supplément) | Élément optionnel, omis du JSON par défaut (spécification affichée). Renseigné à`true`dans le supplément pour`ans.fr.nos`(Nomenclatures des objets de santé, obsolète) | Masquer les autres packages qui ne sont pas des spécifications (voir ci-dessous) |

#### Points d'attention constatés

* **Packages qui ne sont pas des spécifications** : les flux contiennent aussi des IGs de documentation ou de ressources (par exemple `ans.fr.documentation`, `ans.fr.doctrine`, `ans.fr.terminologies`, `ans.fr.nos`, `ans.fr.mos`). Le script les reprend tous ; le supplément indique ceux à masquer (`masque: true`). Seul NOS (`ans.fr.nos`, obsolète) l'est pour l'instant ; les autres sont à décider.
* **Versions en pré-publication** : quand un package n'a jamais été publié en version stable, c'est sa dernière pré-version qui est retenue (par exemple `ans.fhir.fr.document-core`, `ans.fhir.fr.eprescription`, `ans.fhir.fr.tdmi`, `ans.fr.mos`). À confirmer : afficher ou non ces spécifications.
* **Un package, plusieurs entrées possibles** : le même IG peut exister sous plusieurs identifiants (par exemple `ans.fhir.fr.document-core`, `ans.cda.fr.document-core` et `ans.fr.document-core`). Chacun donne une entrée distincte ; le supplément devra préciser comment les regrouper ou les distinguer par le titre.
* **Incohérences dans les flux** : le script signale les items dont la version du `title` diffère de celle du `link` (par exemple `ans.fr.nos#1.2.0` dont le lien pointe vers `1.1.0`) ; le message est visible dans les logs du workflow (voir [Script de génération](script.md)).
* **Spécifications non IG** : celles qui n'ont pas de `package-feed.xml` ne sont pas dans les flux. 30 volets CDA du CI-SIS ont été ajoutés à la main (section `ajouts` du supplément, identifiants = code du volet, ex. `CSE-CS24`, `AVC`, vérifiés le 21/12/2026 contre l'[espace de publication](https://esante.gouv.fr/offres-services/ci-sis/espace-publication)) : leur description reprend le titre, leur porteur et son contact (`ci-sis@esante.gouv.fr`) viennent des valeurs par défaut du supplément, et les trois certificats CSE-CS8/9/24 partagent le même lien. Les IGs publiés hors de `interop.esante.gouv.fr`, sans `package-feed.xml`, sont aussi ajoutés à la main : FR Core (`hl7.fhir.fr.core`, publié sur `hl7.fr`, porteur InteropSanté). Le porteur d'ePrescription est aussi InteropSanté, saisi dans le supplément. Les autres spécifications non IG (Arden, KOS, FHIR, HL7v2, annexes, transport) restent à ajouter. Quand un de ces volets passera au format IG, retirer son ajout pour éviter un doublon.

#### Validation du fichier généré

Le workflow valide le catalogue avec le [validateur FHIR](https://github.com/hapifhir/org.hl7.fhir.core) contre le modèle logique `SpecificationMetadataList` de cet IG (voir [Script de génération](script.md)). L'étape est **bloquante** : à la moindre erreur de validation, le workflow échoue et le catalogue n'est pas mis à jour dans l'IG.

Au 21/12/2026, le fichier généré (63 spécifications) est conforme au modèle logique : le validateur ne signale aucune erreur. C'est le porteur par défaut (ANS : mainteneur, auteur, point de contact) qui satisfait `porteur.type` (1..*) ; il reste à confirmer pour chaque spécification.

