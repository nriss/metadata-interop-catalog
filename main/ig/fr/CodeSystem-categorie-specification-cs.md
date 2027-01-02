This markdown file is for AI - see llms.txt

# Catégories médicales des spécifications d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## CodeSystem: Catégories médicales des spécifications d'interopérabilité 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* [Catégories médicales des spécifications d'interopérabilité (ValueSet)](ValueSet-categorie-specification-vs.md)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "categorie-specification-cs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/categorie-specification-cs",
  "version" : "0.1.0",
  "name" : "CategorieSpecificationCS",
  "title" : "Catégories médicales des spécifications d'interopérabilité",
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
  "description" : "Catégories médicales permettant de classer les spécifications d'interopérabilité.\n\nRègles d'utilisation :\n\n* une catégorie correspond à un domaine métier ou thématique (spécialité médicale, secteur, processus), et non à un standard (FHIR, CDA, …) ni à un domaine HL7 ou IHE, qui sont portés par d'autres métadonnées ;\n* une spécification peut porter plusieurs catégories (`categorie` 0..*) ;\n* le binding de `categorie` est extensible : une spécification dont le domaine n'est pas couvert peut ne pas avoir de catégorie, ou utiliser un code hors du ValueSet ;\n* la catégorie `PROJ` est réservée aux spécifications dédiées à un projet (ex : Annuaire, ROR, SAS) ;\n* le code est en majuscules, sans accent, et son libellé est celui affiché dans la page web générée.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 17,
  "concept" : [{
    "code" : "ANEST",
    "display" : "Anesthésie et réanimation",
    "definition" : "Spécifications relatives à l'anesthésie et à la réanimation"
  },
  {
    "code" : "AVC",
    "display" : "Accident vasculaire cérébral",
    "definition" : "Spécifications relatives à l'accident vasculaire cérébral"
  },
  {
    "code" : "BIO",
    "display" : "Biologie",
    "definition" : "Spécifications relatives à la biologie"
  },
  {
    "code" : "CANCER",
    "display" : "Cancer",
    "definition" : "Spécifications relatives au cancer"
  },
  {
    "code" : "CARD",
    "display" : "Cardiologie",
    "definition" : "Spécifications relatives à la cardiologie"
  },
  {
    "code" : "CSE",
    "display" : "Carnet de santé de l'enfant",
    "definition" : "Spécifications relatives au carnet de santé de l'enfant"
  },
  {
    "code" : "DISP",
    "display" : "Dispensation",
    "definition" : "Spécifications relatives à la dispensation"
  },
  {
    "code" : "DM",
    "display" : "Dispositif médical",
    "definition" : "Spécifications relatives aux dispositifs médicaux"
  },
  {
    "code" : "IMG",
    "display" : "Imagerie",
    "definition" : "Spécifications relatives à l'imagerie"
  },
  {
    "code" : "MS",
    "display" : "Médico-social",
    "definition" : "Spécifications relatives au secteur médico-social"
  },
  {
    "code" : "OBP",
    "display" : "Obstétrique et périnatalité",
    "definition" : "Spécifications relatives à l'obstétrique et à la périnatalité"
  },
  {
    "code" : "OPH",
    "display" : "Ophtalmologie",
    "definition" : "Spécifications relatives à l'ophtalmologie"
  },
  {
    "code" : "PROJ",
    "display" : "Spécification des services de l'ANS",
    "definition" : "Spécification d'interopérabilité dédiée à un projet (ex : Annuaire, ROR, SAS, ...)"
  },
  {
    "code" : "REF",
    "display" : "Spécification de Référence",
    "definition" : "Spécification de référence, sur laquelle s'appuient d'autres spécifications"
  },
  {
    "code" : "REMB",
    "display" : "Historique de remboursement",
    "definition" : "Spécifications relatives à l'historique de remboursement (ex : CNAM)"
  },
  {
    "code" : "TLM",
    "display" : "Télémédecine",
    "definition" : "Spécifications relatives à la télémédecine"
  },
  {
    "code" : "VAC",
    "display" : "Vaccination",
    "definition" : "Spécifications relatives à la vaccination"
  }]
}

```
