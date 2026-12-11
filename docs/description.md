# Description fonctionnelle

## Ce que la base doit permettre
ENregistrer les cinémas et leurs salles
Enregistrer les films
Programmer des séances(films, salle, heure de début, prix)
Consulter le programme d un cinéma
## Entités et règles métier
<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->
Un cinéma a un nom
un film a un nom, durée, genre, année de sortie
Une séance a forcément un prix >= 0
Une séance a lieu dans une salle
Une durée ne peut pas etre <= 0
Une séance a une heure de début et de fin


## Hypothèses
Un cinema a au moins une salle car sinon il ne sert a rien
2 salles n'ont pas le meme nom
Une séance ne projette qu un film
Une séance est soit passé, soit en cours soit à venir
Une séance ne peut accueillir plus de personnes que la capacité de la salle où elle se déroule

## Limites connues
Les restrictions d'ages/avertissements
Il n y a pas de types de séances(3D, 4DX, IMax)
Ne prend pas le pass culture, pas de chèques vacances
