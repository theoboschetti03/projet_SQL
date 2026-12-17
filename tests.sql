-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse prix négatif
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
VALUES (1, 1, -1, 0, '2027-01-12 10:00');

-- @refuse salle de capacité 0
INSERT INTO salle (id_cinema, nom, places)
VALUES (1, 'Salle vide', 0);

-- @refuse film de durée 0
INSERT INTO film (nom, genre, duree_minutes, annee_sortie)
VALUES ('Film sans durée', 'Drame', 0, 2000);

-- @refuse deux cinémas de même nom
INSERT INTO cinema (nom) VALUES ('Le Grand Écran');


-- @refuse séance dans une salle inexistante
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
VALUES (999, 1, 9, 0, '2027-01-12 10:00');

-- @refuse séance sans date de début
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
VALUES (1, 1, 9, 0, NULL);

-- @refuse plus de places vendues que dans la salle
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
VALUES (1, 1, 9, 121, '2027-01-12 10:00');

-- @accepte même nom de salle dans un autre cinéma
INSERT INTO salle (id_cinema, nom, places)
VALUES (2, 'Salle Verte', 50);

-- @accepte salle d'une seule place
INSERT INTO salle (id_cinema, nom, places)
VALUES (1, 'Salle 3', 1); 