# Spécifications non IG - Catalogue de métadonnées d'interopérabilité v0.1.0

## Spécifications non IG

 
There is no translation page available for the current page, so it has been rendered in the default language 

### Spécifications non encore au format IG

> Voir l’[exemple de liste de métadonnées pour les spécifications non IG](Binary-SpecificationMetadataList-non-ig.md).

#### Problèmes et manques identifiés

Les problèmes et manques constatés lors de la constitution de cette liste et de l’[exemple de liste de métadonnées](Binary-SpecificationMetadataList-non-ig.md) sont recensés ci-dessous. La colonne « Résolution » sera renseignée au fur et à mesure.

| | | |
| :--- | :--- | :--- |
| P01 | **Liens vers des pages partagées, des PDF ou des sites externes :**toutes les spécifications de l’exemple ont désormais un lien issu de l’Espace de publication du CI-SIS, mais certains ne pointent pas vers une page dédiée au volet : CSE-CS8, CSE-CS9 et CSE-CS24 partagent la même page ; IMG-KOS et le Guide de gestion des OID pointent directement vers un PDF (IMG-KOS : PDF en version 1.6.5, alors que l’Espace de publication indique 1.6.6) ; les Exemples IHE_XDM pointent vers GitHub ; le Transport synchrone pour les téléservices de l’assurance maladie obligatoire pointe vers le site externe`industriels.sesam-vitale.fr`. Le lien`historique`n’est pas renseigné pour les 4 dernières (IMG-KOS, Guide de gestion des OID, Exemples IHE_XDM, téléservices AMO). |   |
| P02 | **Dates manquantes :**`dateDernierePublication`(obligatoire dans le modèle) est absent pour 4 spécifications : CANCER-CR-ACP (obsolète), Outil de vérification des documents CDA et Exemples IHE_XDM (« voir sur GitHub » dans la source), Transport synchrone pour les téléservices de l’assurance maladie obligatoire. |   |
| P03 | **Versions manquantes :**`version`(obligatoire dans le modèle) est absent pour 3 spécifications : CANCER-CR-ACP, Exemples IHE_XDM, Transport synchrone pour les téléservices de l’assurance maladie obligatoire. |   |
| P04 | **Spécification obsolète :**CANCER-CR-ACP est au statut « Obsolète » dans l’Espace de publication. Elle est marquée`masque = true`dans l’exemple. À confirmer : la masquer, la retirer de la liste ou la conserver. |   |
| P05 | **Identifiants dérivés des titres :**pour les spécifications sans code dans leur titre, l’identifiant a été construit à partir du titre (ex.`ECHANGE-DES-DOCUMENTS-DE-SANTE`). Les identifiants définitifs restent à définir. Deux volets ANEST partageant le même code, leurs identifiants sont construits à partir de leurs titres. |   |
| P06 | **Descriptions génériques :**hormis 3 spécifications, les descriptions sont générées sur un modèle unique (« Volet CDA du CI-SIS (couche métier) : … »). Des descriptions rédigées sont à fournir. |   |
| P07 | **Standards hors ValueSet :**le binding de`standard`étant extensible, les formats absents du ValueSet (Arden, KOS, Excel, IHE XDS, IHE XDM, IHE WIA, Infobutton, XDS, INS) sont utilisés tels quels dans l’exemple. À décider : les ajouter au ValueSet ou les conserver hors liste. Le standard reste non renseigné pour 4 spécifications dont le format n’est pas précisé dans la source (2 annexes et 2 volets de la couche transport). |   |
| P08 | **Domaines HL7 / IHE non renseignés :**aucune spécification de l’exemple n’a de`domaine`, la correspondance avec les valeurs du ValueSet n’étant pas établie. |   |
| P09 | **Catégories incomplètes :**32 spécifications n’ont pas de`categorie`, car leur titre ne comporte pas de code correspondant au ValueSet (ex. CSE, CNAM-HR, DLU, IDL, IPS-FR, SDM-MR, eP-MED-DM, eDisp-MED, spécifications de la couche service ou transport). Des domaines métier tels que le médicament ou la synthèse médicale n’ont pas de catégorie. |   |
| P10 | **Porteur et contact :**le porteur est renseigné par défaut à « ANS » avec le rôle « Mainteneur » pour toutes les spécifications, sans contact. À confirmer pour chaque spécification. |   |
| P11 | **Plusieurs versions par spécification :**une même spécification CDA a plusieurs versions distinctes (fonctionnel, technique, étude des normes et standards), alors que le modèle ne porte qu’une version par spécification. |   |
| P12 | **Historique éclaté :**l’historique des versions est publié sur des pages dédiées à chaque volet, et non sur une page unique. Le lien`historique`reprend la page du volet lorsqu’elle existe (47 spécifications sur 51), sans page d’historique distincte. |   |
| P13 | **Version du Transport synchrone client lourd :**la page du volet indique la version 3.1 (validée le 05/06/2023) alors que le fichier PDF et l’Espace de publication indiquent 3.2. |   |
| P14 | **URL avec caractère invisible :**l’URL de la page du Transport synchrone client lourd se termine par`%E2%80%8B`(espace de largeur nulle). |   |
| P15 | **Partage de Documents de Santé (PDS / PDSm) :**la ligne regroupe PDS (IHE XDS, PDF) et PDSm (FHIR, déjà au format IG). Seul PDS est listé, et l’association des deux dates de publication (27/07/2026 et 01/03/2023) à chaque partie est à confirmer. |   |
| P16 | **Traçabilité des DMI :**seul l’IG`ans.fhir.fr.tdmi`en version`ballot`existe, la version 2.0 validée restant en PDF. La spécification est classée comme non IG. À confirmer. |   |
| P17 | **Gestion de Dossiers Patient Partagés :**le format est indiqué « FHIR » dans la source, à vérifier. |   |
| P18 | **Appariement manuel des IG :**le classement « non IG » repose sur un rapprochement manuel entre les lignes de l’Espace de publication et les IG des`package-feed.xml`. Il est à valider. |   |
| P19 | **Spécification sans version ni date :**les exemples IHE_XDM et le volet Transport synchrone pour les téléservices de l’assurance maladie obligatoire sont des liens sans document daté dans la source. À traiter comme des spécifications à part entière ou à exclure de la liste. |   |

Cette page liste les spécifications du CI-SIS qui ne sont **pas encore publiées au format Implementation Guide (IG)**, d’après l’[Espace de publication du CI-SIS](https://esante.gouv.fr/offres-services/ci-sis/espace-publication) (mise à jour du 20 novembre 2026). Elles sont aujourd’hui publiées sous forme de documents PDF et doivent être ajoutées « en dur » dans le fichier d’agrégation, via le fichier des specs non IG (voir le schéma d’alimentation de la [page d’accueil](index.md)).

Une spécification est considérée comme déjà au format IG lorsqu’un IG correspondant est référencé dans l’un des `package-feed.xml` de `interop.esante.gouv.fr`. Les volets déjà au format IG (par exemple Mesures de santé, Annuaire, SAS, Transfert de données DUI, Gestion d’agendas partagés ou Transport synchrone pour API REST, Téléradiologie et les deux volets HL7v2 de transport de documents CDA) ne figurent donc pas ici.

#### Couche métier

Tous les volets de la couche métier sont aujourd’hui publiés au format PDF.

| | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Volet de référence | CDA | Structuration minimale des documents de santé | 1.16.8 | Validé | 05/05/2026 |
| Volet de référence | CDA | Modèles de contenus CDA | 3.19 | Validé | 02/11/2026 |
| Volet | CDA | ANEST - Compte-rendu de consultation pré-anesthésique | 2022.01 | Validé | 06/12/2022 |
| Volet | CDA | ANEST - Compte-rendu d’anesthésie | 2022.01 | Validé | 06/12/2022 |
| Volet | CDA | AVC - Accident vasculaire cérébral | 2022.01 | Validé | 18/09/2025 |
| Volet | CDA | BIO-TROD - Test rapide d’orientation diagnostique | 2024.01 | Validé | 10/11/2026 |
| Volet | CDA | BIO-CR-BIO - Compte-rendu d’examens de biologie médicale | 2024.01 | Validé | 14/04/2026 |
| Volet | CDA | CANCER-CR-ACP - Compte-rendu d’anatomie et de cytologie pathologiques |   | Obsolète |   |
| Volet | CDA | CANCER-CR-GM - Compte-rendu de génétique moléculaire | 2022.01 | Validé | 06/12/2022 |
| Volet | CDA | CANCER-D2LM - Dématérialisation de la seconde lecture de mammographie | 2022.01 | Validé | 12/03/2025 |
| Volet | CDA | CANCER-FRCP - Fiche de réunion de concertation pluridisciplinaire | 2025.01 | Validé | 27/08/2025 |
| Volet | CDA | CANCER-PPS - Programme personnalisé de soins en cancérologie | 2025.01 | Validé | 27/08/2025 |
| Volet | CDA | CARD-F-PRC - Cardiologie : Fiches patient à risque en cardiologie | 2022.01 | Validé | 25/03/2025 |
| Volet | CDA | CNAM-HR - Données de remboursement | 2021.01 | Validé | 17/05/2024 |
| Volet | CDA | CSE-CS8 - 1er certificat de santé de l’enfant | 2026.01 | Validé | 23/07/2026 |
| Volet | CDA | CSE-CS9 - 2ème certificat de santé de l’enfant | 2025.01 | Validé | 23/07/2026 |
| Volet | CDA | CSE-CS24 - 3ème certificat de santé de l’enfant | 2025.01 | Validé | 04/09/2026 |
| Volet | CDA | CSE-MDE - Mesures de l’enfant | 2023.01 | Validé | 07/03/2023 |
| Volet | CDA | DLU - Dossier de liaison d’urgence | 2025.01 | Validé | 18/11/2025 |
| Volet | Arden | DSBP-BPCO - Dataset de bonnes pratiques BPCO | 1.0 | Validé | 17/09/2015 |
| Volet | CDA | eP-MED-DM - ePrescription de produits de santé (médicaments et/ou dispositifs médicaux) | 2024.01 | Validé | 18/11/2024 |
| Volet | CDA | eDisp-MED - eDispensation de médicaments | 2024.01 | Validé | 21/11/2024 |
| Volet | CDA | IDL - Informations de liaison | 2022.01 | Validé | 06/12/2022 |
| Volet | CDA | IMG-DA-IMG - Demande d’actes d’imagerie | 2024.01 | Validé | 20/02/2024 |
| Volet | CDA | IMG-CR-IMG - Compte-rendu d’imagerie | 2024.01 | Validé | 12/12/2025 |
| Volet | KOS | IMG-KOS - Références d’objets d’un examen d’imagerie | 1.6.6 | Validé | 15/06/2026 |
| Volet | CDA | IPS-FR - Synthèse médicale | 2024.01 | Validé | 13/10/2025 |
| Volet | CDA | OBP - Obstétrique et périnatalité | 2024.01 | Validé | 03/01/2024 |
| Volet | CDA | OPH-BRE - Ophtalmologie - Bilan de réfraction | 2022.02 | Validé | 21/12/2022 |
| Volet | CDA | OPH-CR-RTN - Compte-rendu de rétinographie | 2022.01 | Validé | 06/12/2022 |
| Volet | Arden | RAMA - Règles d’activation de mémos et d’alertes | 1.0 | Validé | 27/10/2015 |
| Volet | CDA | SDM-MR - Set de données - maladies rares | 2025.01 | Validé | 10/12/2025 |
| Volet | CDA | TLM - Télémédecine | 2026.01 | Validé | 05/05/2026 |
| Volet | CDA | VAC - Vaccination | 2023.01 | Validé | 02/03/2026 |
| Annexe | Excel | Vocabulaire et jeux de valeurs | 2.14 | Validé | 20/11/2026 |
| Annexe | CDA | Outil de vérification des documents CDA | 3.0 | Validé | Voir sur GitHub |
| Exemples | IHE_XDM | Exemples IHE_XDM |   |   | Voir sur GitHub |

#### Couche service

| | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Volet | IHE XDS | Partage de Documents de Santé (PDS) | 1.16.5 | Validé | 27/07/2026 |
| Volet | IHE XDM | Échange des Documents de Santé | 1.8 | Validé | 30/04/2023 |
| Volet | FHIR | Gestion de Dossiers Patient Partagés | 1.7 | Validé | 10/02/2021 |
| Volet | Infobutton | RRC - Recherche et Récupération de Connaissances | 1.0 | Validé | 27/10/2015 |
| Volet | FHIR | Accès aux recommandations vaccinales | 1.0 | Validé | 14/03/2019 |
| Volet | FHIR | Traçabilité des DMI (l’IG`ans.fhir.fr.tdmi`n’existe qu’en version ballot) | 2.0 | Validé | 23/01/2023 |
| Volet | IHE WIA | Accès aux Documents de Santé en Imagerie | 1.3 | Validé | 30/09/2024 |
| Annexe | CDA / XDS | Lien entre l’en-tête CDA et les métadonnées XDS | 1.6 | Validé | 23/10/2023 |
| Annexe | XDS | Transformation des métadonnées XDS dans la syntaxe ebRIM-ebRS | 1.6 | Validé | 21/12/2022 |
| Annexe | INS | Prise en charge de l’INS dans les volets du CI-SIS | 1.7 | Validé | 13/09/2024 |
| Annexe |   | [Sources des données personnes et structures](https://esante.gouv.fr/annexe-sources-des-donnees-personnes-et-structures) | 1.7 | Validé | 25/10/2023 |
| Annexe |   | Guide de gestion des OID | 0.1 | Validé | 15/04/2022 |

#### Couche transport

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Volet | Transport synchrone client lourd pour les services en santé | 3.2 | Validé | 05/06/2023 |
| Volet | Transport synchrone pour les téléservices de l’assurance maladie obligatoire |   |   |   |

#### Remarques

* Le volet « Partage de Documents de Santé » regroupe PDS (IHE XDS, au format PDF) et PDSm (FHIR, déjà au format IG : `ans.fhir.fr.pdsm`) : seul PDS figure dans cette liste.
* Le volet « Traçabilité des DMI » apparaît ici car seule une version `ballot` de l’IG existe à ce jour, la version validée 2.0 restant publiée en PDF.
* Les versions et dates sont celles de l’Espace de publication du CI-SIS à la date indiquée ci-dessus et peuvent évoluer.

