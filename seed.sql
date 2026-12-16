-- =====================================================================
-- Cinémas de Dijon - données
-- Exécuté juste après schema.sql. Privilégiez les cas métier (voir le
-- README) plutôt que le volume.
-- =====================================================================
INSERT INTO cinema (nom) VALUES
  ('Le Grand Écran'),
  ('Ciné Odéon'),
  ('Étoile Lumière');

INSERT INTO salle (id_cinema, nom, places) VALUES
  (1, 'Salle 1', 120),
  (1, 'Salle 2',  80),
  (2, 'Salle 1', 150),
  (2, 'Salle 2',  60),
  (3, 'Salle 1', 200),
  (3, 'Salle 2', 100);

INSERT INTO film (nom, genre, duree_minutes, annee_sortie) VALUES
  ('La revanche des siths',            'Science-fiction',     140, 2005),
  ('Gladiator',                        'Action',              155, 2000),
  ('L Odysée',                         'Peplum mythologique', 173, 2026),
  ('La cité de la peur',               'Comédie',             100, 1994),
  ('Le comte de Monte-Christo',        'Science-fiction',     178, 2024),
  ('Shining',                          'Horreur',             146, 1980),
  ('Conjuring : les dossiers Warren',  'Thriller',            112, 2013),
  ('Irréversible',                     'Drame',               97, 2002);

INSERT INTO seance (id_salle, id_film, prix, places_reservees, date_heure_debut) VALUES
  (1, 1,  9.50,  45, '2027-01-11 14:00'),  
  (1, 2, 11.00, 110, '2027-01-11 20:30'),  
  (2, 3,  8.00,  30, '2027-01-12 16:15'),  
  (3, 4, 10.50,  98, '2027-01-12 18:00'),  
  (4, 5,  7.50,  12, '2027-01-13 15:00'),  
  (5, 6, 12.00, 185, '2027-01-13 21:00'),  
  (6, 7,  9.00,   0, '2027-01-14 17:30'),  
  (3, 8, 10.50,  60, '2027-01-14 20:00'), 
  (1, 4,  9.50,  70, '2027-01-15 14:00'), 
  (5, 2, 12.00, 150, '2027-01-15 20:00'), 
  (2, 3,  8.00,  75, '2027-01-16 14:00'),  
  (6, 5,  9.00,  88, '2027-01-16 20:30'),  
  (3, 1, 10.50,  40, '2027-01-17 15:00'),  
  (5, 8, 12.00, 120, '2027-01-17 18:00');  