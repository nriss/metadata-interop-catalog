This markdown file is for AI - see llms.txt

# Domaines HL7 et IHE des spécifications d'interopérabilité - Catalogue de métadonnées d'interopérabilité v0.1.0

## CodeSystem: Domaines HL7 et IHE des spécifications d'interopérabilité 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* [Domaines HL7 et IHE des spécifications d'interopérabilité (ValueSet)](ValueSet-domaine-specification-vs.md)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "domaine-specification-cs",
  "url" : "https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog/CodeSystem/domaine-specification-cs",
  "version" : "0.1.0",
  "name" : "DomaineSpecificationCS",
  "title" : "Domaines HL7 et IHE des spécifications d'interopérabilité",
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
  "description" : "Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 9,
  "concept" : [{
    "code" : "ITInfrastructure",
    "display" : "IT Infrastructure",
    "definition" : "Domaine IHE IT Infrastructure"
  },
  {
    "code" : "PatientCareCoordination",
    "display" : "Patient Care Coordination",
    "definition" : "Domaine IHE Patient Care Coordination"
  },
  {
    "code" : "PathologyLaboratoryMedicine",
    "display" : "Pathology and Laboratory Medicine",
    "definition" : "Domaine IHE Pathology and Laboratory Medicine"
  },
  {
    "code" : "Pharmacy",
    "display" : "Pharmacy",
    "definition" : "Domaine IHE Pharmacy"
  },
  {
    "code" : "Radiology",
    "display" : "Radiology",
    "definition" : "Domaine IHE Radiology"
  },
  {
    "code" : "EyeCare",
    "display" : "Eye Care",
    "definition" : "Domaine IHE Eye Care"
  },
  {
    "code" : "QualityResearchPublicHealth",
    "display" : "Quality, Research and Public Health",
    "definition" : "Domaine IHE Quality, Research and Public Health"
  },
  {
    "code" : "Devices",
    "display" : "Devices",
    "definition" : "Domaine IHE Devices"
  },
  {
    "code" : "ArdenSyntax",
    "display" : "HL7. The Arden Syntax for Medical Logic Systems",
    "definition" : "Domaine HL7 Arden Syntax for Medical Logic Systems"
  }]
}

```
