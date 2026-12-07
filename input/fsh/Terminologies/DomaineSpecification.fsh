CodeSystem: DomaineSpecificationCS
Id: domaine-specification-cs
Title: "Domaines HL7 et IHE des spécifications d'interopérabilité"
Description: "Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité."
* ^caseSensitive = true
* #ITInfrastructure "IT Infrastructure" "Domaine IHE IT Infrastructure"
* #PatientCareCoordination "Patient Care Coordination" "Domaine IHE Patient Care Coordination"
* #PathologyLaboratoryMedicine "Pathology and Laboratory Medicine" "Domaine IHE Pathology and Laboratory Medicine"
* #Pharmacy "Pharmacy" "Domaine IHE Pharmacy"
* #Radiology "Radiology" "Domaine IHE Radiology"
* #EyeCare "Eye Care" "Domaine IHE Eye Care"
* #QualityResearchPublicHealth "Quality, Research and Public Health" "Domaine IHE Quality, Research and Public Health"
* #Devices "Devices" "Domaine IHE Devices"
* #ArdenSyntax "HL7. The Arden Syntax for Medical Logic Systems" "Domaine HL7 Arden Syntax for Medical Logic Systems"

ValueSet: DomaineSpecificationVS
Id: domaine-specification-vs
Title: "Domaines HL7 et IHE des spécifications d'interopérabilité (ValueSet)"
Description: "Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité."
* include codes from system DomaineSpecificationCS
