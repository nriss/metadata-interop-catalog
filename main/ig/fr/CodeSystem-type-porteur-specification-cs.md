This markdown file is for AI - see llms.txt

# Types de porteur des spécifications d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## CodeSystem: Types de porteur des spécifications d'interopérabilité 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* [Types de porteur des spécifications d'interopérabilité (ValueSet)](ValueSet-type-porteur-specification-vs.md)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "type-porteur-specification-cs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/type-porteur-specification-cs",
  "version" : "0.1.0",
  "name" : "TypePorteurSpecificationCS",
  "title" : "Types de porteur des spécifications d'interopérabilité",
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
  "description" : "Rôles d'un porteur vis-à-vis d'une spécification d'interopérabilité.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "Mainteneur",
    "display" : "Mainteneur",
    "definition" : "Porteur chargé de la maintenance de la spécification"
  },
  {
    "code" : "Auteur",
    "display" : "Auteur",
    "definition" : "Porteur auteur de la spécification"
  },
  {
    "code" : "PointDeContact",
    "display" : "Point de contact",
    "definition" : "Porteur à contacter pour la spécification"
  }]
}

```
