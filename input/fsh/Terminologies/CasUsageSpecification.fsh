CodeSystem: CasUsageSpecificationCS
Id: cas-usage-specification-cs
Title: "Cas d'usage des spécifications d'interopérabilité"
Description: "Cas d'usage couverts par les spécifications d'interopérabilité."
* ^caseSensitive = true
* #Biologie "Biologie" "Cas d'usage relatifs à la biologie"
* #Cancerologie "Cancérologie" "Cas d'usage relatifs à la cancérologie"
* #Imagerie "Imagerie" "Cas d'usage relatifs à l'imagerie"
* #Medicament "Médicament" "Cas d'usage relatifs au médicament"
* #SyntheseMedicale "Synthèse médicale" "Cas d'usage relatifs à la synthèse médicale"

ValueSet: CasUsageSpecificationVS
Id: cas-usage-specification-vs
Title: "Cas d'usage des spécifications d'interopérabilité (ValueSet)"
Description: "Cas d'usage couverts par les spécifications d'interopérabilité : Biologie, Cancérologie, Imagerie, Médicament, Synthèse médicale."
* include codes from system CasUsageSpecificationCS
