<p style="padding: 5px; border-radius: 5px; border: 2px solid maroon; background: #ffffe6; width: 65%">
<b>Brief description of this Implementation Guide</b><br>
This Implementation Guide defines the metadata model of the interoperability specifications published by ANS (title, description, latest version, links, standard, tags, categories, domains and owner), and documents the script that generates the catalogue of specifications from the <code>package-feed.xml</code> feeds.
</p>

{% if site.data.info.releaselabel == 'ci-build' %}
<div style="width: 65%">
    <blockquote class="stu-note">
    <p>Cet Implementation Guide n'est pas la version courante, il s'agit de la version en intégration continue soumise à des changements fréquents uniquement destinée à suivre les travaux en cours. La version courante sera accessible via l'URL canonique suite à la première release : https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog</p>
    </blockquote>
</div>
{% endif %}


{% if site.data.info.releaselabel == 'public-comment' %}
<div style="width: 65%">
<blockquote class="stu-note">
<p>
  <b>Attention !</b>
  <br>
 Cet Implementation Guide est actuellement en concertation. La version courante est accessible à l'adresse : https://interop.esante.gouv.fr/ig/fhir/metadata-interop-catalog
</p>
</blockquote>
</div>
{% endif %}


<!--  A décommenter si CI-SIS
<div class="figure">
    <img src="ci-sis-logo.png" alt="CI-SIS" title="Logo du CI-SIS" style="width:100%;">
</div>
-->

### Introduction

Cet IG a pour but de préparer le remplacement de l'[espace de publication actuel](https://esante.gouv.fr/offres-services/ci-sis/espace-publication).

L'objectif de ce travail est d'avoir une page similaire à celle ci-dessous ([Produits et services de l'ANS](https://esante.gouv.fr/produits-services)), avec des « cards » qui représentent chaque spécification d'interopérabilité. Ces cards sont générées automatiquement à partir d'un fichier de métadonnées qui compile toutes les spécifications existantes. Un modèle logique et des exemples ont été définis dans cet IG pour proposer le modèle de données de ces métadonnées. Le catalogue lui-même est généré automatiquement par un script, dont le code et les workflows sont dans le même dépôt que cet IG.

<figure style="text-align: center; margin: 0 auto;">
    <img src="card.png" alt="Exemple de format cible : cards de présentation filtrables, issues de la page Produits et services de l'ANS" style="max-width: 100%;">
    <figcaption style="text-align: center;">Exemple de format cible : des « cards » filtrables (source : <a href="https://esante.gouv.fr/produits-services">esante.gouv.fr/produits-services</a>)</figcaption>
</figure>
<br clear="all"/>

### Contenu de cet IG

| Élément | Contenu |
| --- | --- |
| [Modèles logiques](artifacts.html) | `SpecificationMetadata` (une spécification) et `SpecificationMetadataList` (la liste), avec leurs jeux de valeurs (standard, tag, catégorie, domaine, type de porteur) |
| [Exemples](artifacts.html) | Listes de métadonnées construites à partir des flux (spécifications IG) et de l'Espace de publication du CI-SIS ([spécifications non IG](specs-non-ig.html)) |
| [Script de génération du catalogue](script.html) | Fonctionnement du script qui produit `specifications.json`, liens vers le code et les workflows |
| [Alimentation des métadonnées](alimentation-metadonnees.html) | Origine de chaque donnée du modèle, ce qui manque dans les flux et ce que le fichier de supplément apporte |
| [Catalogue généré](https://github.com/nriss/metadata-interop-catalog/blob/catalog-data/specifications.json) | `specifications.json`, mis à jour chaque jour par le workflow sur la branche `catalog-data` |

### Sources d'informations actuelles

Les métadonnées des spécifications d'interopérabilité sont actuellement issues des flux `package-feed.xml` suivants :

* [https://interop.esante.gouv.fr/package-feed.xml](https://interop.esante.gouv.fr/package-feed.xml)
* [https://interop.esante.gouv.fr/ig/package-feed.xml](https://interop.esante.gouv.fr/ig/package-feed.xml)
* [https://interop.esante.gouv.fr/ig/fhir/package-feed.xml](https://interop.esante.gouv.fr/ig/fhir/package-feed.xml)
* [https://interop.esante.gouv.fr/ig/cda/package-feed.xml](https://interop.esante.gouv.fr/ig/cda/package-feed.xml)
* [https://interop.esante.gouv.fr/ig/hl7v2/package-feed.xml](https://interop.esante.gouv.fr/ig/hl7v2/package-feed.xml)

Ces URL sont listées dans la section `flux` du fichier de supplément [`catalogue-supplement.yml`](https://github.com/nriss/metadata-interop-catalog/blob/main/input/data/catalogue-supplement.yml), lu par le script de génération du catalogue (voir [Script de génération du catalogue](script.html)). Les flux ne contiennent qu'une partie des informations du modèle : le détail de ce qu'ils fournissent et de ce qui manque est sur la page [Alimentation des métadonnées](alimentation-metadonnees.html).

#### Schéma d'alimentation

Les différents `package-feed.xml` alimentent automatiquement un **fichier d'agrégation** : le [script de génération](script.html) les compile dans un fichier JSON unique conforme au modèle logique `SpecificationMetadataList`, qui référence l'ensemble des spécifications actuelles. Il lit aussi, pour chaque IG, sa ressource `ImplementationGuide` et son `package-list.json`. Le **fichier de supplément** (`catalogue-supplement.yml`) complète les informations non disponibles dans ces sources (par exemple `categorie` et `tag`, ou le porteur par défaut). Sa section `ajouts` permet par ailleurs d'ajouter en dur des lignes dans le fichier d'agrégation pour les spécifications qui n'ont pas de `package-feed.xml`, comme les spécifications qui resteront au format PDF et dont les pages web (par exemple [Annexe : sources des données personnes et structures](https://esante.gouv.fr/annexe-sources-des-donnees-personnes-et-structures)) seront migrées côté interop.esante. Le workflow GitHub qui exécute le script publie le résultat chaque jour sur la branche `catalog-data`. Le fichier d'agrégation alimente à son tour automatiquement le site d'affichage des spécifications.

<figure style="text-align: center; margin: 0 auto;">
{% include flux-alimentation.svg %}
<figcaption style="text-align: center;">Schéma d'alimentation : package-feed.xml, script de compilation, fichier d'agrégation conforme au modèle logique, site d'affichage</figcaption>
</figure>
<br clear="all"/>

#### Problématiques : les spécifications qui ne sont pas encore au format IG

Certaines spécifications ne sont pas encore publiées sous forme d'Implementation Guide (voir la [liste des spécifications non IG](specs-non-ig.html)). Elles n'ont donc pas de correspondance en `package-feed.xml`.

**Exemple : les spécifications CDA.** Les spécifications CDA existantes sont publiées uniquement sous forme de documents PDF. Toutes leurs informations, y compris l'historique des versions, sont renseignées sur la page [Espace de publication du CI-SIS](https://esante.gouv.fr/offres-services/ci-sis/espace-publication). Les nouvelles spécifications CDA seront, elles, publiées sous forme d'IG et référencées dans le flux `https://interop.esante.gouv.fr/ig/cda/package-feed.xml`.

Cet exemple illustre une double problématique :

* **Plusieurs versions par spécification :** une même spécification CDA a plusieurs versions distinctes, une pour le fonctionnel, une pour le technique et une pour l'étude des normes et standards. Le modèle de métadonnées (une version par spécification) doit donc être adapté ou décliné pour les représenter.
* **Un historique éclaté :** l'historique est publié sur des pages dédiées à chaque volet, par exemple [Volet Cancer PPS (Programme Personnalisé de Soins en cancérologie)](https://esante.gouv.fr/volet-cancer-pps-programme-personnalise-de-soins-en-cancerologie), et non sur une page unique.

Deux options sont envisageables pour assurer la cohérence des sources :

* adapter l'outil afin qu'il sache lire les informations de cette page ;
* englober les PDF dans des Implementation Guides afin de produire un `package-feed.xml` cohérent avec les autres standards.

**État actuel.** En attendant, ces spécifications sont ajoutées à la main dans la section `ajouts` du fichier de supplément (30 volets CDA du CI-SIS à ce jour, ainsi que des IGs publiés hors de `interop.esante.gouv.fr` comme FR Core). Quand l'une d'elles passe au format IG, son ajout doit être retiré pour éviter un doublon : le script s'arrête en erreur si le même identifiant est présent deux fois.

##### Solution proposée

Créer un IG qui encapsule les PDF des spécifications qui ne sont pas encore au format IG. Chaque IG est publié avec son `package-feed.xml`, ce qui rend ces spécifications référençables de la même manière que les autres standards, sans adapter l'outil.

Lorsque ces spécifications passeront au « full IG » (par exemple les spécifications CDA), le problème sera automatiquement réglé : les IGs complets remplaceront les IGs d'encapsulation des PDF et seront déjà référencés dans les `package-feed.xml` existants (par exemple `https://interop.esante.gouv.fr/ig/cda/package-feed.xml` pour le CDA).

### Dépendances

{% lang-fragment dependency-table.xhtml %}

### Propriété intellectuelle

{% lang-fragment ip-statements.xhtml %}
