This markdown file is for AI - see llms.txt

# Métadonnées d'une spécification d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## Modèle logique: Métadonnées d'une spécification d'interopérabilité 

**Utilisations:**

* Utilise ce/t/te Modèle logique: [Liste des métadonnées de spécifications d'interopérabilité](StructureDefinition-specification-metadata-list.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ans.fhir.fr.metadata-interop-catalog|current/StructureDefinition/StructureDefinition-specification-metadata.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

Cette structure est dérivée de [Base](http://build.fhir.org/types.html#Base) 

#### Bindings terminologiques (différentiel)

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Base](http://build.fhir.org/types.html#Base) 

 **Vue différentielle** 

Cette structure est dérivée de [Base](http://build.fhir.org/types.html#Base) 

#### Bindings terminologiques (différentiel)

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Base](http://build.fhir.org/types.html#Base) 

 

Autres représentations du profil : [CSV](../StructureDefinition-specification-metadata.csv), [Excel](../StructureDefinition-specification-metadata.xlsx) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "specification-metadata",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/StructureDefinition/specification-metadata",
  "version" : "0.1.0",
  "name" : "SpecificationMetadata",
  "title" : "Métadonnées d'une spécification d'interopérabilité",
  "status" : "draft",
  "date" : "2027-01-02T11:57:27+00:00",
  "publisher" : "Agence du Numérique en Santé (ANS) - 2-10 Rue d'Oradour-sur-Glane, 75015 Paris",
  "contact" : [{
    "name" : "Agence du Numérique en Santé (ANS) - 2-10 Rue d'Oradour-sur-Glane, 75015 Paris",
    "telecom" : [{
      "system" : "url",
      "value" : "https://esante.gouv.fr"
    }]
  }],
  "description" : "Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "kind" : "logical",
  "abstract" : false,
  "type" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/StructureDefinition/specification-metadata",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Base|4.0.1",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "specification-metadata",
      "path" : "specification-metadata",
      "short" : "Métadonnées d'une spécification d'interopérabilité",
      "definition" : "Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation."
    },
    {
      "id" : "specification-metadata.titre",
      "path" : "specification-metadata.titre",
      "short" : "Titre de la spécification (ex. Annuaire Santé, Service d'accès aux soins)",
      "definition" : "Nom de la spécification, affiché comme titre de la card (ex. Annuaire Santé, Service d'accès aux soins).",
      "comment" : "Le titre doit permettre d'identifier la spécification sans ambiguïté sur la page, qui regroupe des spécifications de standards différents.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.description",
      "path" : "specification-metadata.description",
      "short" : "Description de la spécification : objectif et périmètre",
      "definition" : "Texte de présentation de la spécification, affiché sur la card : objectif et périmètre fonctionnel, en texte brut.",
      "comment" : "Le texte doit rester court et compréhensible par un lecteur non technique, le détail étant porté par la spécification elle-même.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.dateDernierePublication",
      "path" : "specification-metadata.dateDernierePublication",
      "short" : "Date de dernière publication de la spécification (AAAA-MM-JJ, ex. 2026-02-18)",
      "definition" : "Date de publication de la version la plus récente de la spécification, au format AAAA-MM-JJ.",
      "comment" : "Cette date change à chaque nouvelle publication de la spécification. Elle ne correspond pas à la date de création initiale de la spécification.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "date"
      }]
    },
    {
      "id" : "specification-metadata.identifiant",
      "path" : "specification-metadata.identifiant",
      "short" : "Identifiant unique et stable de la spécification (ex. ans.fhir.fr.annuaire, ans.fhir.fr.sas)",
      "definition" : "Identifiant unique et stable de la spécification, identique d'une version à l'autre (ex. ans.fhir.fr.annuaire, ans.fhir.fr.sas).",
      "comment" : "Pour un IG FHIR, il s'agit de l'identifiant du package (ex. ans.fhir.fr.sas). Il permet de rapprocher les différentes versions d'une même spécification.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.version",
      "path" : "specification-metadata.version",
      "short" : "Numéro de la dernière version publiée de la spécification (ex. 1.2.0 ; privilégier le semver)",
      "definition" : "Numéro de la version la plus récente publiée de la spécification (ex. 1.2.0). Il est recommandé de privilégier le versionnement sémantique (semver : MAJEUR.MINEUR.CORRECTIF).",
      "comment" : "Seule la dernière version publiée est référencée. Les versions antérieures sont accessibles via le lien vers la page historique.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.statutMaturite",
      "path" : "specification-metadata.statutMaturite",
      "short" : "Statut de maturité de la spécification (ex. draft, final-text)",
      "definition" : "Niveau de maturité de la version publiée, selon le cycle de vie de la doctrine du CI-SIS : brouillon, concertation publique, pour mise en œuvre, texte final, retirée, obsolète.",
      "comment" : "Pour un IG FHIR, il se déduit du label de publication de la version (ci-build : draft, ballot : public-comment, trial-use : for-implementation).",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/statut-maturite-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.liens",
      "path" : "specification-metadata.liens",
      "short" : "Liens vers les ressources associées : spécification, historique, ci-build, dépôt source",
      "definition" : "Ensemble des liens vers les ressources associées à la spécification : spécification publiée, historique des versions, version ci-build et dépôt source.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "specification-metadata.liens.historique",
      "path" : "specification-metadata.liens.historique",
      "short" : "Lien vers la page historique des versions (ex. change-log de l'IG, page esante.gouv.fr du volet)",
      "definition" : "Lien vers la page présentant l'historique des versions de la spécification et leurs évolutions (ex. change-log d'un IG, page dédiée du site esante.gouv.fr).",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "url"
      }]
    },
    {
      "id" : "specification-metadata.liens.ciBuild",
      "path" : "specification-metadata.liens.ciBuild",
      "short" : "Lien vers la version ci-build, en cours de développement (ex. https://ansforge.github.io/…)",
      "definition" : "Lien vers la version ci-build de la spécification : version en cours de développement, régénérée par l'intégration continue à chaque modification.",
      "comment" : "Cette version n'est pas stable et ne doit pas être utilisée pour une mise en œuvre.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "url"
      }]
    },
    {
      "id" : "specification-metadata.liens.source",
      "path" : "specification-metadata.liens.source",
      "short" : "Lien vers le dépôt source de la spécification (ex. dépôt GitHub)",
      "definition" : "Lien vers le dépôt contenant les sources de la spécification (ex. dépôt GitHub), permettant de consulter le code et de remonter des demandes d'évolution.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "url"
      }]
    },
    {
      "id" : "specification-metadata.liens.specification",
      "path" : "specification-metadata.liens.specification",
      "short" : "Lien vers la dernière version publiée (ex. https://interop.esante.gouv.fr/ig/fhir/sas/, sans numéro de version)",
      "definition" : "Lien vers la dernière version publiée de la spécification (ex. page d'accueil de l'IG publié sur interop.esante.gouv.fr).",
      "comment" : "C'est le lien principal de la card : seul lien obligatoire.",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "url"
      }]
    },
    {
      "id" : "specification-metadata.standard",
      "path" : "specification-metadata.standard",
      "short" : "Standard(s) de la spécification : FHIR, CDA, HL7v2",
      "definition" : "Standard sur lequel repose la spécification (FHIR, CDA, HL7v2). Une spécification peut reposer sur plusieurs standards.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/standard-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.tag",
      "path" : "specification-metadata.tag",
      "short" : "Tag(s) de rattachement de la spécification (ex. CI-SIS)",
      "definition" : "Tags permettant de rattacher la spécification à un ensemble de référence (ex. CI-SIS) et de filtrer la page des spécifications.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/tag-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.categorie",
      "path" : "specification-metadata.categorie",
      "short" : "Catégorie médicale (ex. Biologie, Imagerie, Vaccination)",
      "definition" : "Catégories médicales de la spécification (spécialité, domaine de soins ou thématique de santé), permettant de la retrouver par domaine.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/categorie-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.domaine",
      "path" : "specification-metadata.domaine",
      "short" : "Domaine HL7 ou IHE de la spécification (ex. IT Infrastructure, Radiology, Pharmacy)",
      "definition" : "Domaines HL7 ou IHE auxquels se rattache la spécification (ex. IT Infrastructure, Patient Care Coordination, Radiology). Une spécification peut relever de plusieurs domaines.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/domaine-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.porteur",
      "path" : "specification-metadata.porteur",
      "short" : "Porteur(s) de la spécification (ex. ANS, InteropSanté, HL7 Europe) et leur rôle",
      "definition" : "Organisations ou personnes responsables de la spécification (ANS, InteropSanté, HL7 Europe, …), avec leur rôle vis-à-vis de la spécification.",
      "comment" : "Un même porteur peut cumuler plusieurs rôles (ex. à la fois auteur et mainteneur). Une spécification peut avoir plusieurs porteurs.",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "specification-metadata.porteur.name",
      "path" : "specification-metadata.porteur.name",
      "short" : "Nom du porteur (ex. ANS, InteropSanté, HL7 Europe)",
      "definition" : "Nom de l'organisation ou de la personne porteuse (ex. ANS, InteropSanté, HL7 Europe).",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.porteur.contact",
      "path" : "specification-metadata.porteur.contact",
      "short" : "Contact du porteur (e-mail ou lien vers une page de contact)",
      "definition" : "Moyen de contacter le porteur : adresse e-mail ou lien vers une page de contact.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "specification-metadata.porteur.type",
      "path" : "specification-metadata.porteur.type",
      "short" : "Rôle(s) du porteur : mainteneur, auteur, point de contact",
      "definition" : "Rôles du porteur vis-à-vis de la spécification : mainteneur, auteur, point de contact.",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/type-porteur-specification-vs|0.1.0"
      }
    },
    {
      "id" : "specification-metadata.masque",
      "path" : "specification-metadata.masque",
      "short" : "Masquer la spécification sur la page web (oui/non, par défaut non : affichée)",
      "definition" : "Indique si la spécification doit être cachée sur la page web des spécifications d'interopérabilité (true : masquée, false : affichée).",
      "comment" : "Élément optionnel : en son absence, la spécification est affichée. Il permet de retirer une spécification de la page sans supprimer ses métadonnées du fichier d'agrégation.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    }]
  }
}

```
