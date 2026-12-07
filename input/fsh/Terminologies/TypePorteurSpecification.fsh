CodeSystem: TypePorteurSpecificationCS
Id: type-porteur-specification-cs
Title: "Types de porteur des spécifications d'interopérabilité"
Description: "Rôles d'un porteur vis-à-vis d'une spécification d'interopérabilité."
* ^caseSensitive = true
* #Mainteneur "Mainteneur" "Porteur chargé de la maintenance de la spécification"
* #Auteur "Auteur" "Porteur auteur de la spécification"
* #PointDeContact "Point de contact" "Porteur à contacter pour la spécification"

ValueSet: TypePorteurSpecificationVS
Id: type-porteur-specification-vs
Title: "Types de porteur des spécifications d'interopérabilité (ValueSet)"
Description: "Rôles d'un porteur vis-à-vis d'une spécification : mainteneur, auteur, point de contact."
* include codes from system TypePorteurSpecificationCS
