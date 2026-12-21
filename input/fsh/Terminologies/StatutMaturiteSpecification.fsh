CodeSystem: StatutMaturiteSpecificationCS
Id: statut-maturite-specification-cs
Title: "Statuts de maturité des spécifications d'interopérabilité"
Description: """Statuts de maturité d'une spécification d'interopérabilité, selon le cycle de vie de la doctrine du CI-SIS.

Correspondance avec le label de publication des IGs FHIR (`package-list.json`, `publication-request.json`) :

* `draft` : ci-build ;
* `public-comment` : ballot ;
* `for-implementation` : trial-use ;
* `final-text` : final-text ;
* `withdrawn` et `deprecated` : withdrawn.
"""
* ^caseSensitive = true
* #draft "Brouillon" "Spécification en cours d'élaboration"
* #public-comment "Concertation publique" "Spécification soumise à concertation (ballot)"
* #for-implementation "Pour mise en œuvre" "Spécification stable, destinée à être mise en œuvre et à recueillir des retours"
* #final-text "Texte final" "Spécification validée"
* #withdrawn "Retirée" "Spécification retirée"
* #deprecated "Obsolète" "Spécification dépréciée, remplacée ou à ne plus utiliser"

ValueSet: StatutMaturiteSpecificationVS
Id: statut-maturite-specification-vs
Title: "Statuts de maturité des spécifications d'interopérabilité (ValueSet)"
Description: "Statuts de maturité d'une spécification d'interopérabilité : brouillon, concertation publique, pour mise en œuvre, texte final, retirée, obsolète."
* include codes from system StatutMaturiteSpecificationCS
