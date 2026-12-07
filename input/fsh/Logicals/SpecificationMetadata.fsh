Logical: SpecificationMetadata
Parent: Base
Id: specification-metadata
Title: "Métadonnées d'une spécification d'interopérabilité"
Description: "Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation."


* titre 1..1 string "Titre" "Titre de la spécification, tel qu'affiché sur la card (ex. Annuaire Santé, Service d'accès aux soins)"
* description 1..1 markdown "Description" "Texte de présentation de la spécification (objectif et périmètre), affiché sur la card. Le format Markdown est autorisé"
* dateDernierePublication 1..1 date "Date de dernière publication" "Date de publication de la dernière version de la spécification, au format AAAA-MM-JJ"
* identifiant 1..1 string "Identifiant" "Identifiant unique et stable de la spécification, identique d'une version à l'autre (ex. ans.fhir.fr.annuaire, ans.fhir.fr.sas)"
* version 1..1 string "Numéro de version" "Numéro de la dernière version publiée de la spécification (ex. 1.2.0)"
* liens 1..1 BackboneElement "Liens" "Liens vers les différentes ressources associées à la spécification (spécification publiée, historique des versions, version ci-build, dépôt source)"
  * historique 0..1 url "Lien vers la page historique" "Lien vers la page présentant l'historique des versions de la spécification (ex. change-log d'un IG, page dédiée du site esante.gouv.fr)"
  * ciBuild 0..1 url "Lien ci-build" "Lien vers la version ci-build de la spécification, c'est-à-dire la version en cours de développement, générée par l'intégration continue"
  * source 0..1 url "Lien source" "Lien vers le dépôt contenant les sources de la spécification (ex. dépôt GitHub)"
  * specification 1..1 url "Lien vers la spécification" "Lien vers la dernière version publiée de la spécification (ex. page d'accueil de l'IG publié sur interop.esante.gouv.fr)"
* standard 0..* code "Standard" "Standard sur lequel repose la spécification (FHIR, CDA, HL7v2). Une spécification peut reposer sur plusieurs standards"
* standard from StandardSpecificationVS (extensible)
* tag 0..* code "Tag" "Tags permettant de rattacher la spécification à un ensemble de référence (ex. CI-SIS) et de filtrer la page des spécifications"
* tag from TagSpecificationVS (extensible)
* categorie 0..* code "Catégorie" "Catégories métier ou thématiques de la spécification (ex. Biologie, Imagerie, Vaccination), permettant de la retrouver par domaine"
* categorie from CategorieSpecificationVS (extensible)
* porteur 1..* BackboneElement "Porteur" "Organisation et personnes responsables de la spécification (ANS, InteropSanté, HL7 Europe, …), avec leur rôle"
  * name 1..1 string "Nom" "Nom de l'organisation porteuse (ex. ANS, InteropSanté, HL7 Europe)"
  * contact 0..1 string "Contact" "Moyen de contacter le porteur (adresse e-mail ou lien vers une page de contact)"
  * type 1..* code "Type" "Rôles du porteur vis-à-vis de la spécification (mainteneur, auteur, point de contact)"
  * type from TypePorteurSpecificationVS (extensible)
