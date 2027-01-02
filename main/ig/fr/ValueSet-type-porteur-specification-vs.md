This markdown file is for AI - see llms.txt

# Types de porteur des spécifications d'interopérabilité (ValueSet) - Catalogue de métadonnées d'interopérabilité v0.1.0

## ValueSet: Types de porteur des spécifications d'interopérabilité (ValueSet) 

 **References** 

* [Métadonnées d'une spécification d'interopérabilité](StructureDefinition-specification-metadata.md)

### Définition logique (CLD)

 

### Expansion

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "type-porteur-specification-vs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/ValueSet/type-porteur-specification-vs",
  "version" : "0.1.0",
  "name" : "TypePorteurSpecificationVS",
  "title" : "Types de porteur des spécifications d'interopérabilité (ValueSet)",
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
  "description" : "Rôles d'un porteur vis-à-vis d'une spécification : mainteneur, auteur, point de contact.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/type-porteur-specification-cs",
      "version" : "0.1.0"
    }]
  }
}

```
