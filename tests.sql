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
SELECT (SELECT MIN(id_salle) FROM salle), (SELECT MIN(id_film) FROM film),
       -1.00, 0, '2027-01-12 10:00';

-- @refuse capacité de salle nulle
INSERT INTO salle (id_cinema, nom, places)
SELECT MIN(id_cinema), 'Salle vide', 0 FROM cinema;

-- @refuse durée de film nulle
INSERT INTO film (nom, genre, duree_minutes, annee_sortie)
VALUES ('Film sans durée', 'Drame', 0, 2000);

-- @refuse capacité de salle négative
INSERT INTO salle (id_cinema, nom, places)
SELECT MIN(id_cinema), 'Salle négative', -10 FROM cinema;

INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
SELECT (SELECT MIN(id_salle) FROM salle), (SELECT MIN(id_film) FROM film),
       9.00, -1, '2027-01-12 10:00';

-- @refuse séance sans date de début
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
SELECT (SELECT MIN(id_salle) FROM salle), (SELECT MIN(id_film) FROM film),
       9.00, 0, NULL;
-- @accepte séance à prix inconnu
-INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
SELECT (SELECT MIN(id_salle) FROM salle), (SELECT MIN(id_film) FROM film),
       NULL, 0, '2027-01-12 10:00';


-- @accepte séance gratuite (prix = 0)
INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut)
SELECT (SELECT MIN(id_salle) FROM salle), (SELECT MIN(id_film) FROM film),
       0, 0, '2027-01-12 11:00';