CodeSystem: StatutMaturiteSpecificationCS
Id: statut-maturite-specification-cs
Title: "Statuts de maturité des spécifications d'interopérabilité"
Description: """Statuts de maturité d'une spécification d'interopérabilité, tels que définis par la doctrine du CI-SIS ([Bonnes pratiques](https://interop.esante.gouv.fr/ig/documentation/mod_bonnes_pratiques.html#release-dun-ig-fhir)).

Correspondance avec le label de publication des IGs FHIR (`releaseLabel` de `sushi-config.yaml`, `status` de `publication-request.json`) :

* `draft` : ci-build ;
* `public-comment` : ballot ;
* `for-implementation` : trial-use ;
* `final-text` : final-text (release) ;
* `withdrawn` ou `deprecated` : retired / withdrawn.
"""
* ^caseSensitive = true
* #draft "Version de travail" "Spécification en cours d'élaboration"
* #public-comment "En concertation" "Spécification soumise à concertation (ballot)"
* #for-implementation "Pour implémentation" "Spécification stable, destinée à être mise en œuvre et à recueillir des retours"
* #final-text "Texte final" "Spécification validée"
* #withdrawn "Retirée" "Spécification retirée"
* #deprecated "Obsolète" "Spécification dépréciée, remplacée ou à ne plus utiliser"

ValueSet: StatutMaturiteSpecificationVS
Id: statut-maturite-specification-vs
Title: "Statuts de maturité des spécifications d'interopérabilité (ValueSet)"
Description: "Statuts de maturité d'une spécification d'interopérabilité : version de travail, en concertation, pour implémentation, texte final, retirée, obsolète, tels que définis dans le [cycle de vie des spécifications](https://interop.esante.gouv.fr/ig/doctrine/cycle-de-vie.html#cycle-de-vie-des-sp%C3%A9cifications)."
* include codes from system StatutMaturiteSpecificationCS
