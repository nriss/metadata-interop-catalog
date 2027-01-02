This markdown file is for AI - see llms.txt

# Tags des spécifications d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## CodeSystem: Tags des spécifications d'interopérabilité 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* [Tags des spécifications d'interopérabilité (ValueSet)](ValueSet-tag-specification-vs.md)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "tag-specification-cs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/tag-specification-cs",
  "version" : "0.1.0",
  "name" : "TagSpecificationCS",
  "title" : "Tags des spécifications d'interopérabilité",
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
  "description" : "Tags permettant de classer les spécifications d'interopérabilité.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "CI-SIS",
    "display" : "CI-SIS",
    "definition" : "Spécification du Cadre d'Interopérabilité des Systèmes d'Information de Santé"
  }]
}

```
