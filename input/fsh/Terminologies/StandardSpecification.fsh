CodeSystem: StandardSpecificationCS
Id: standard-specification-cs
Title: "Standards des spécifications d'interopérabilité"
Description: "Standards utilisés par les spécifications d'interopérabilité."
* ^caseSensitive = true
* #FHIR "FHIR" "Spécification basée sur le standard HL7 FHIR"
* #CDA "CDA" "Spécification basée sur le standard HL7 CDA"
* #HL7v2 "HL7v2" "Spécification basée sur le standard HL7 v2"

ValueSet: StandardSpecificationVS
Id: standard-specification-vs
Title: "Standards des spécifications d'interopérabilité (ValueSet)"
Description: "Standards utilisés par les spécifications d'interopérabilité : FHIR, CDA, HL7v2."
* include codes from system StandardSpecificationCS
