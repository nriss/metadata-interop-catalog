This markdown file is for AI - see llms.txt

# Statuts de maturité des spécifications d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## CodeSystem: Statuts de maturité des spécifications d'interopérabilité 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* [Statuts de maturité des spécifications d'interopérabilité (ValueSet)](ValueSet-statut-maturite-specification-vs.md)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "statut-maturite-specification-cs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/statut-maturite-specification-cs",
  "version" : "0.1.0",
  "name" : "StatutMaturiteSpecificationCS",
  "title" : "Statuts de maturité des spécifications d'interopérabilité",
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
  "description" : "Statuts de maturité d'une spécification d'interopérabilité, tels que définis par la doctrine du CI-SIS ([Bonnes pratiques](https://interop.esante.gouv.fr/ig/documentation/mod_bonnes_pratiques.html#release-dun-ig-fhir)).\n\nCorrespondance avec le label de publication des IGs FHIR (`releaseLabel` de `sushi-config.yaml`, `status` de `publication-request.json`) :\n\n* `draft` : ci-build ;\n* `public-comment` : ballot ;\n* `for-implementation` : trial-use ;\n* `final-text` : final-text (release) ;\n* `withdrawn` ou `deprecated` : retired / withdrawn.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "draft",
    "display" : "Version de travail",
    "definition" : "Spécification en cours d'élaboration"
  },
  {
    "code" : "public-comment",
    "display" : "En concertation",
    "definition" : "Spécification soumise à concertation (ballot)"
  },
  {
    "code" : "for-implementation",
    "display" : "Pour implémentation",
    "definition" : "Spécification stable, destinée à être mise en œuvre et à recueillir des retours"
  },
  {
    "code" : "final-text",
    "display" : "Texte final",
    "definition" : "Spécification validée"
  },
  {
    "code" : "withdrawn",
    "display" : "Retirée",
    "definition" : "Spécification retirée"
  },
  {
    "code" : "deprecated",
    "display" : "Obsolète",
    "definition" : "Spécification dépréciée, remplacée ou à ne plus utiliser"
  }]
}

```
