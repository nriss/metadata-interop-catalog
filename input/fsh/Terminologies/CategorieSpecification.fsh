CodeSystem: CategorieSpecificationCS
Id: categorie-specification-cs
Title: "Catégories médicales des spécifications d'interopérabilité"
Description: """Catégories médicales permettant de classer les spécifications d'interopérabilité.

Règles d'utilisation :

* une catégorie correspond à un domaine métier ou thématique (spécialité médicale, secteur, processus), et non à un standard (FHIR, CDA, …) ni à un domaine HL7 ou IHE, qui sont portés par d'autres métadonnées ;
* une spécification peut porter plusieurs catégories (`categorie` 0..*) ;
* le binding de `categorie` est extensible : une spécification dont le domaine n'est pas couvert peut ne pas avoir de catégorie, ou utiliser un code hors du ValueSet ;
* la catégorie `PROJ` est réservée aux spécifications dédiées à un projet (ex : Annuaire, ROR, SAS) ;
* le code est en majuscules, sans accent, et son libellé est celui affiché dans la page web générée.
"""
* ^caseSensitive = true
* #ANEST "Anesthésie et réanimation" "Spécifications relatives à l'anesthésie et à la réanimation"
* #AVC "Accident vasculaire cérébral" "Spécifications relatives à l'accident vasculaire cérébral"
* #BIO "Biologie" "Spécifications relatives à la biologie"
* #CANCER "Cancer" "Spécifications relatives au cancer"
* #CARD "Cardiologie" "Spécifications relatives à la cardiologie"
* #CSE "Carnet de santé de l'enfant" "Spécifications relatives au carnet de santé de l'enfant"
* #DISP "Dispensation" "Spécifications relatives à la dispensation"
* #DM "Dispositif médical" "Spécifications relatives aux dispositifs médicaux"
* #IMG "Imagerie" "Spécifications relatives à l'imagerie"
* #MS "Médico-social" "Spécifications relatives au secteur médico-social"
* #OBP "Obstétrique et périnatalité" "Spécifications relatives à l'obstétrique et à la périnatalité"
* #OPH "Ophtalmologie" "Spécifications relatives à l'ophtalmologie"
* #PROJ "Spécification des services de l'ANS" "Spécification d'interopérabilité dédiée à un projet (ex : Annuaire, ROR, SAS, ...)"
* #REF "Spécification de Référence" "Spécification de référence, sur laquelle s'appuient d'autres spécifications"
* #REMB "Historique de remboursement" "Spécifications relatives à l'historique de remboursement (ex : CNAM)"
* #TLM "Télémédecine" "Spécifications relatives à la télémédecine"
* #VAC "Vaccination" "Spécifications relatives à la vaccination"

ValueSet: CategorieSpecificationVS
Id: categorie-specification-vs
Title: "Catégories médicales des spécifications d'interopérabilité (ValueSet)"
Description: "Catégories médicales permettant de classer les spécifications d'interopérabilité."
* include codes from system CategorieSpecificationCS
