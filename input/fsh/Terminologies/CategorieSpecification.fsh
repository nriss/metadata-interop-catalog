CodeSystem: CategorieSpecificationCS
Id: categorie-specification-cs
Title: "Catégories des spécifications d'interopérabilité"
Description: "Catégories permettant de classer les spécifications d'interopérabilité."
* ^caseSensitive = true
* #ANEST "Anesthésie" "Spécifications relatives à l'anesthésie"
* #AVC "Accident vasculaire cérébral" "Spécifications relatives à l'accident vasculaire cérébral"
* #BIO "Biologie" "Spécifications relatives à la biologie"
* #CANCER "Cancer" "Spécifications relatives au cancer"
* #CARD "Cardiologie" "Spécifications relatives à la cardiologie"
* #IMG "Imagerie" "Spécifications relatives à l'imagerie"
* #OBP "Obstétrique et périnatalité" "Spécifications relatives à l'obstétrique et à la périnatalité"
* #OPH "Ophtalmologie" "Spécifications relatives à l'ophtalmologie"
* #PROJ "Projet" "Spécification d'interopérabilité dédiée à un projet (ex : Annuaire, ROR, SAS, ...)"
* #TLM "Télémédecine" "Spécifications relatives à la télémédecine"
* #VAC "Vaccination" "Spécifications relatives à la vaccination"

ValueSet: CategorieSpecificationVS
Id: categorie-specification-vs
Title: "Catégories des spécifications d'interopérabilité (ValueSet)"
Description: "Catégories permettant de classer les spécifications d'interopérabilité."
* include codes from system CategorieSpecificationCS
