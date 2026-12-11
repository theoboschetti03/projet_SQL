# Description fonctionnelle

## Ce que la base doit permettre

## Entités et règles métier
<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->
Un cinéma a un nom
un film a un nom, durée, genre
Une séance a forcément un prix >= 0
Une séance a lieu dans une salle
Une durée ne peut pas etre <= 0
Une séance a une heure de début et de fin


## Hypothèses
Un cinema a au moins une salle car sinon il ne sert a rien
2 salles n'ont pas le meme nom
Une séance ne projette qu un film
Une séance est soit passé, soit en cours soit à venir

## Limites connues
Les restrictions d'ages/avertissements
Il n y a pas de types de séances(3D, 4DX, IMax)
Ne prend pas le pass culture, pas de chèques vacances