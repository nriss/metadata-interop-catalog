window.artifactsTableData = {
  "fr": {
    "labels": {
      "type":        "Type",
      "category":    "Catégorie",
      "useGrouping": "Utiliser le regroupement",
      "clearAll":      "Tout effacer",
      "linkToSection": "Lien vers cette section",
      "headings":      "En-têtes",
      "headingsFull":  "Complets",
      "headingsTitle": "Titre",
      "headingsNone":  "Aucun"
    },
    "groupDescriptions": {
      "-str-logicalmodel": "Ils définissent des modèles de données qui représentent le domaine couvert par ce guide d&#39;implémentation."
      ,"-term-valueset": "Ils définissent des ensembles de codes utilisés par les systèmes conformes au présent guide d&#39;implémentation."
      ,"-term-codesystem": "Ils définissent les nouveaux systèmes de codes utilisés par les systèmes conformes au présent guide d&#39;implémentation."
    },
    "rows": [
      { "p":1, "gid":"-str-logicalmodel", "g":"Structures: Modèles logiques", "n":"Liste des métadonnées de spécifications d'interopérabilité", "i":"specification-metadata-list", "t":"StructureDefinition", "u":"StructureDefinition-specification-metadata-list.html", "r":"StructureDefinition/specification-metadata-list", "d":"<p>Modèle logique de la liste des métadonnées de spécifications d'interopérabilité, utilisée pour mettre à jour la page web des spécifications d'interopérabilité générée automatiquement.</p>" },
      { "p":1, "gid":"-str-logicalmodel", "g":"Structures: Modèles logiques", "n":"Métadonnées d'une spécification d'interopérabilité", "i":"specification-metadata", "t":"StructureDefinition", "u":"StructureDefinition-specification-metadata.html", "r":"StructureDefinition/specification-metadata", "d":"<p>Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Catégories médicales des spécifications d'interopérabilité (ValueSet)", "i":"categorie-specification-vs", "t":"ValueSet", "u":"ValueSet-categorie-specification-vs.html", "r":"ValueSet/categorie-specification-vs", "d":"<p>Catégories médicales permettant de classer les spécifications d'interopérabilité.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Domaines HL7 et IHE des spécifications d'interopérabilité (ValueSet)", "i":"domaine-specification-vs", "t":"ValueSet", "u":"ValueSet-domaine-specification-vs.html", "r":"ValueSet/domaine-specification-vs", "d":"<p>Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Standards des spécifications d'interopérabilité (ValueSet)", "i":"standard-specification-vs", "t":"ValueSet", "u":"ValueSet-standard-specification-vs.html", "r":"ValueSet/standard-specification-vs", "d":"<p>Standards utilisés par les spécifications d'interopérabilité : FHIR, CDA, HL7v2.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Tags des spécifications d'interopérabilité (ValueSet)", "i":"tag-specification-vs", "t":"ValueSet", "u":"ValueSet-tag-specification-vs.html", "r":"ValueSet/tag-specification-vs", "d":"<p>Tags permettant de classer les spécifications d'interopérabilité : CI-SIS.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Types de porteur des spécifications d'interopérabilité (ValueSet)", "i":"type-porteur-specification-vs", "t":"ValueSet", "u":"ValueSet-type-porteur-specification-vs.html", "r":"ValueSet/type-porteur-specification-vs", "d":"<p>Rôles d'un porteur vis-à-vis d'une spécification : mainteneur, auteur, point de contact.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminologie: Systèmes de codes (CodeSystems)", "n":"Catégories médicales des spécifications d'interopérabilité", "i":"categorie-specification-cs", "t":"CodeSystem", "u":"CodeSystem-categorie-specification-cs.html", "r":"CodeSystem/categorie-specification-cs", "d":"<p>Catégories médicales permettant de classer les spécifications d'interopérabilité.</p>\n<p>Règles d'utilisation :</p>\n<ul>\n<li>une catégorie correspond à un domaine métier ou thématique (spécialité médicale, secteur, processus), et non à un standard (FHIR, CDA, …) ni à un domaine HL7 ou IHE, qui sont portés par d'autres métadonnées ;</li>\n<li>une spécification peut porter plusieurs catégories (<code>categorie</code> 0..*) ;</li>\n<li>le binding de <code>categorie</code> est extensible : une spécification dont le domaine n'est pas couvert peut ne pas avoir de catégorie, ou utiliser un code hors du ValueSet ;</li>\n<li>la catégorie <code>PROJ</code> est réservée aux spécifications dédiées à un projet (ex : Annuaire, ROR, SAS) ;</li>\n<li>le code est en majuscules, sans accent, et son libellé est celui affiché dans la page web générée.</li>\n</ul>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminologie: Systèmes de codes (CodeSystems)", "n":"Domaines HL7 et IHE des spécifications d'interopérabilité", "i":"domaine-specification-cs", "t":"CodeSystem", "u":"CodeSystem-domaine-specification-cs.html", "r":"CodeSystem/domaine-specification-cs", "d":"<p>Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminologie: Systèmes de codes (CodeSystems)", "n":"Standards des spécifications d'interopérabilité", "i":"standard-specification-cs", "t":"CodeSystem", "u":"CodeSystem-standard-specification-cs.html", "r":"CodeSystem/standard-specification-cs", "d":"<p>Standards utilisés par les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminologie: Systèmes de codes (CodeSystems)", "n":"Tags des spécifications d'interopérabilité", "i":"tag-specification-cs", "t":"CodeSystem", "u":"CodeSystem-tag-specification-cs.html", "r":"CodeSystem/tag-specification-cs", "d":"<p>Tags permettant de classer les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminologie: Systèmes de codes (CodeSystems)", "n":"Types de porteur des spécifications d'interopérabilité", "i":"type-porteur-specification-cs", "t":"CodeSystem", "u":"CodeSystem-type-porteur-specification-cs.html", "r":"CodeSystem/type-porteur-specification-cs", "d":"<p>Rôles d'un porteur vis-à-vis d'une spécification d'interopérabilité.</p>" }
    ]
  },
  "en": {
    "labels": {
      "type":        "Type",
      "category":    "Category",
      "useGrouping": "Use grouping",
      "clearAll":      "Clear all",
      "linkToSection": "Link to this section",
      "headings":      "Headings",
      "headingsFull":  "Full",
      "headingsTitle": "Title",
      "headingsNone":  "None"
    },
    "groupDescriptions": {
      "-str-logicalmodel": "These define data models that represent the domain covered by this implementation guide in more business-friendly terms than the underlying FHIR resources."
      ,"-term-valueset": "These define sets of codes used by systems conforming to this implementation guide."
      ,"-term-codesystem": "These define new code systems used by systems conforming to this implementation guide."
    },
    "rows": [
      { "p":1, "gid":"-str-logicalmodel", "g":"Structures: Logical Models", "n":"Liste des métadonnées de spécifications d'interopérabilité", "i":"specification-metadata-list", "t":"StructureDefinition", "u":"StructureDefinition-specification-metadata-list.html", "r":"StructureDefinition/specification-metadata-list", "d":"<p>Modèle logique de la liste des métadonnées de spécifications d'interopérabilité, utilisée pour mettre à jour la page web des spécifications d'interopérabilité générée automatiquement.</p>" },
      { "p":1, "gid":"-str-logicalmodel", "g":"Structures: Logical Models", "n":"Métadonnées d'une spécification d'interopérabilité", "i":"specification-metadata", "t":"StructureDefinition", "u":"StructureDefinition-specification-metadata.html", "r":"StructureDefinition/specification-metadata", "d":"<p>Modèle logique des métadonnées d'une spécification d'interopérabilité (FHIR, CDA, HL7v2…). Chaque instance correspond à une « card » de la page web des spécifications d'interopérabilité, générée automatiquement à partir du fichier d'agrégation.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Catégories médicales des spécifications d'interopérabilité (ValueSet)", "i":"categorie-specification-vs", "t":"ValueSet", "u":"ValueSet-categorie-specification-vs.html", "r":"ValueSet/categorie-specification-vs", "d":"<p>Catégories médicales permettant de classer les spécifications d'interopérabilité.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Domaines HL7 et IHE des spécifications d'interopérabilité (ValueSet)", "i":"domaine-specification-vs", "t":"ValueSet", "u":"ValueSet-domaine-specification-vs.html", "r":"ValueSet/domaine-specification-vs", "d":"<p>Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Standards des spécifications d'interopérabilité (ValueSet)", "i":"standard-specification-vs", "t":"ValueSet", "u":"ValueSet-standard-specification-vs.html", "r":"ValueSet/standard-specification-vs", "d":"<p>Standards utilisés par les spécifications d'interopérabilité : FHIR, CDA, HL7v2.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Tags des spécifications d'interopérabilité (ValueSet)", "i":"tag-specification-vs", "t":"ValueSet", "u":"ValueSet-tag-specification-vs.html", "r":"ValueSet/tag-specification-vs", "d":"<p>Tags permettant de classer les spécifications d'interopérabilité : CI-SIS.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Types de porteur des spécifications d'interopérabilité (ValueSet)", "i":"type-porteur-specification-vs", "t":"ValueSet", "u":"ValueSet-type-porteur-specification-vs.html", "r":"ValueSet/type-porteur-specification-vs", "d":"<p>Rôles d'un porteur vis-à-vis d'une spécification : mainteneur, auteur, point de contact.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminology: Code Systems", "n":"Catégories médicales des spécifications d'interopérabilité", "i":"categorie-specification-cs", "t":"CodeSystem", "u":"CodeSystem-categorie-specification-cs.html", "r":"CodeSystem/categorie-specification-cs", "d":"<p>Catégories médicales permettant de classer les spécifications d'interopérabilité.</p>\n<p>Règles d'utilisation :</p>\n<ul>\n<li>une catégorie correspond à un domaine métier ou thématique (spécialité médicale, secteur, processus), et non à un standard (FHIR, CDA, …) ni à un domaine HL7 ou IHE, qui sont portés par d'autres métadonnées ;</li>\n<li>une spécification peut porter plusieurs catégories (<code>categorie</code> 0..*) ;</li>\n<li>le binding de <code>categorie</code> est extensible : une spécification dont le domaine n'est pas couvert peut ne pas avoir de catégorie, ou utiliser un code hors du ValueSet ;</li>\n<li>la catégorie <code>PROJ</code> est réservée aux spécifications dédiées à un projet (ex : Annuaire, ROR, SAS) ;</li>\n<li>le code est en majuscules, sans accent, et son libellé est celui affiché dans la page web générée.</li>\n</ul>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminology: Code Systems", "n":"Domaines HL7 et IHE des spécifications d'interopérabilité", "i":"domaine-specification-cs", "t":"CodeSystem", "u":"CodeSystem-domaine-specification-cs.html", "r":"CodeSystem/domaine-specification-cs", "d":"<p>Domaines HL7 et IHE auxquels se rattachent les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminology: Code Systems", "n":"Standards des spécifications d'interopérabilité", "i":"standard-specification-cs", "t":"CodeSystem", "u":"CodeSystem-standard-specification-cs.html", "r":"CodeSystem/standard-specification-cs", "d":"<p>Standards utilisés par les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminology: Code Systems", "n":"Tags des spécifications d'interopérabilité", "i":"tag-specification-cs", "t":"CodeSystem", "u":"CodeSystem-tag-specification-cs.html", "r":"CodeSystem/tag-specification-cs", "d":"<p>Tags permettant de classer les spécifications d'interopérabilité.</p>" },
      { "p":3, "gid":"-term-codesystem", "g":"Terminology: Code Systems", "n":"Types de porteur des spécifications d'interopérabilité", "i":"type-porteur-specification-cs", "t":"CodeSystem", "u":"CodeSystem-type-porteur-specification-cs.html", "r":"CodeSystem/type-porteur-specification-cs", "d":"<p>Rôles d'un porteur vis-à-vis d'une spécification d'interopérabilité.</p>" }
    ]
  }
};
