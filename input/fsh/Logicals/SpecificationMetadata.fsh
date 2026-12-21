Logical: SpecificationMetadata
Parent: Base
Id: specification-metadata
Title: "Métadonnées d'une spécification d'interopérabilité"
Description: "Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation."


* titre 1..1 string "Titre de la spécification (ex. Annuaire Santé, Service d'accès aux soins)" "Nom de la spécification, affiché comme titre de la card (ex. Annuaire Santé, Service d'accès aux soins)."
* titre ^comment = "Le titre doit permettre d'identifier la spécification sans ambiguïté sur la page, qui regroupe des spécifications de standards différents."
* description 1..1 string "Description de la spécification : objectif et périmètre" "Texte de présentation de la spécification, affiché sur la card : objectif et périmètre fonctionnel, en texte brut."
* description ^comment = "Le texte doit rester court et compréhensible par un lecteur non technique, le détail étant porté par la spécification elle-même."
* dateDernierePublication 1..1 date "Date de dernière publication de la spécification (AAAA-MM-JJ, ex. 2026-02-18)" "Date de publication de la version la plus récente de la spécification, au format AAAA-MM-JJ."
* dateDernierePublication ^comment = "Cette date change à chaque nouvelle publication de la spécification. Elle ne correspond pas à la date de création initiale de la spécification."
* identifiant 1..1 string "Identifiant unique et stable de la spécification (ex. ans.fhir.fr.annuaire, ans.fhir.fr.sas)" "Identifiant unique et stable de la spécification, identique d'une version à l'autre (ex. ans.fhir.fr.annuaire, ans.fhir.fr.sas)."
* identifiant ^comment = "Pour un IG FHIR, il s'agit de l'identifiant du package (ex. ans.fhir.fr.sas). Il permet de rapprocher les différentes versions d'une même spécification."
* version 1..1 string "Numéro de la dernière version publiée de la spécification (ex. 1.2.0 ; privilégier le semver)" "Numéro de la version la plus récente publiée de la spécification (ex. 1.2.0). Il est recommandé de privilégier le versionnement sémantique (semver : MAJEUR.MINEUR.CORRECTIF)."
* version ^comment = "Seule la dernière version publiée est référencée. Les versions antérieures sont accessibles via le lien vers la page historique."
* statutMaturite 1..1 code "Statut de maturité de la spécification (ex. draft, final-text)" "Niveau de maturité de la version publiée, selon le cycle de vie de la doctrine du CI-SIS : brouillon, concertation publique, pour mise en œuvre, texte final, retirée, obsolète."
* statutMaturite ^comment = "Pour un IG FHIR, il se déduit du label de publication de la version (ci-build : draft, ballot : public-comment, trial-use : for implementation)."
* statutMaturite from StatutMaturiteSpecificationVS (required)
* liens 1..1 BackboneElement "Liens vers les ressources associées : spécification, historique, ci-build, dépôt source" "Ensemble des liens vers les ressources associées à la spécification : spécification publiée, historique des versions, version ci-build et dépôt source."
  * historique 0..1 url "Lien vers la page historique des versions (ex. change-log de l'IG, page esante.gouv.fr du volet)" "Lien vers la page présentant l'historique des versions de la spécification et leurs évolutions (ex. change-log d'un IG, page dédiée du site esante.gouv.fr)."
  * ciBuild 0..1 url "Lien vers la version ci-build, en cours de développement (ex. https://ansforge.github.io/…)" "Lien vers la version ci-build de la spécification : version en cours de développement, régénérée par l'intégration continue à chaque modification."
  * ciBuild ^comment = "Cette version n'est pas stable et ne doit pas être utilisée pour une mise en œuvre."
  * source 0..1 url "Lien vers le dépôt source de la spécification (ex. dépôt GitHub)" "Lien vers le dépôt contenant les sources de la spécification (ex. dépôt GitHub), permettant de consulter le code et de remonter des demandes d'évolution."
  * specification 1..1 url "Lien vers la dernière version publiée (ex. https://interop.esante.gouv.fr/ig/fhir/sas/, sans numéro de version)" "Lien vers la dernière version publiée de la spécification (ex. page d'accueil de l'IG publié sur interop.esante.gouv.fr)."
  * specification ^comment = "C'est le lien principal de la card : seul lien obligatoire."
* standard 0..* code "Standard(s) de la spécification : FHIR, CDA, HL7v2" "Standard sur lequel repose la spécification (FHIR, CDA, HL7v2). Une spécification peut reposer sur plusieurs standards."
* standard from StandardSpecificationVS (extensible)
* tag 0..* code "Tag(s) de rattachement de la spécification (ex. CI-SIS)" "Tags permettant de rattacher la spécification à un ensemble de référence (ex. CI-SIS) et de filtrer la page des spécifications."
* tag from TagSpecificationVS (extensible)
* categorie 0..* code "Catégorie médicale (ex. Biologie, Imagerie, Vaccination)" "Catégories médicales de la spécification (spécialité, domaine de soins ou thématique de santé), permettant de la retrouver par domaine."
* categorie from CategorieSpecificationVS (extensible)
* domaine 0..* code "Domaine HL7 ou IHE de la spécification (ex. IT Infrastructure, Radiology, Pharmacy)" "Domaines HL7 ou IHE auxquels se rattache la spécification (ex. IT Infrastructure, Patient Care Coordination, Radiology). Une spécification peut relever de plusieurs domaines."
* domaine from DomaineSpecificationVS (extensible)
* porteur 1..* BackboneElement "Porteur(s) de la spécification (ex. ANS, InteropSanté, HL7 Europe) et leur rôle" "Organisations ou personnes responsables de la spécification (ANS, InteropSanté, HL7 Europe, …), avec leur rôle vis-à-vis de la spécification."
* porteur ^comment = "Un même porteur peut cumuler plusieurs rôles (ex. à la fois auteur et mainteneur). Une spécification peut avoir plusieurs porteurs."
  * name 1..1 string "Nom du porteur (ex. ANS, InteropSanté, HL7 Europe)" "Nom de l'organisation ou de la personne porteuse (ex. ANS, InteropSanté, HL7 Europe)."
  * contact 0..1 string "Contact du porteur (e-mail ou lien vers une page de contact)" "Moyen de contacter le porteur : adresse e-mail ou lien vers une page de contact."
  * type 1..* code "Rôle(s) du porteur : mainteneur, auteur, point de contact" "Rôles du porteur vis-à-vis de la spécification : mainteneur, auteur, point de contact."
  * type from TypePorteurSpecificationVS (extensible)
* masque 0..1 boolean "Masquer la spécification sur la page web (oui/non, par défaut non : affichée)" "Indique si la spécification doit être cachée sur la page web des spécifications d'interopérabilité (true : masquée, false : affichée)."
* masque ^comment = "Élément optionnel : en son absence, la spécification est affichée. Il permet de retirer une spécification de la page sans supprimer ses métadonnées du fichier d'agrégation."
