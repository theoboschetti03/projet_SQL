# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :
salut est ce que tu pourrais me faire un tableau de données en SQL a partir de ce cours ci joint en ajoutant toutes les consignes du projets, comme par exemple de regles métiers, un digramme mermaid ainsi que tous les tests eet requêtes nécessaires( avec cours complet en piece jointe dans le prompt)

2. **Proposition reçue** (extrait utile) :
Les 8 livrables du projet « Cinémas de Dijon » sont prêts, et j'ai tout testé dans un PostgreSQL local : le schéma et les données se chargent, les 21 blocs de tests réagissent comme prévu, et Q1 à Q5 donnent exactement les résultats calculés à la main.

Les fichiers sont à ranger comme dans le cours : description.md, diagramme.md et ia.md vont dans docs/, les autres à la racine du dépôt.

schema.sql : 5 tables (cinema, salle, genre, film, seance) avec clés primaires, clés étrangères, contraintes CHECK et UNIQUE, plus les 3 vues v_cinema, v_film et v_seance. Chaque contrainte est liée à une règle (R1 à R12) de description.md.
seed.sql : 4 cinémas, 10 films, 3 genres et 16 séances, construites pour piéger les requêtes fausses. On y trouve notamment :
un cinéma et un film sans séance dans la semaine ;
un prix inconnu et un prix à 7,00 € pile ;
une séance complète ;
le dimanche 17 à 21 h, ainsi que des séances avant et après la semaine ;
un film dans 3 cinémas ;
deux séances ex æquo au taux de remplissage le plus bas, et deux films ex æquo à la 3e place du top.
tests.sql : 15 blocs @refuse (chacun refusé pour la bonne raison) et 6 blocs @accepte (cas limites valides).
queries.sql : Q1 à Q5, chacune avec sa réponse calculée à la main en commentaire. Résultats obtenus :
Question    Résultat
Q1    Pathé 6 séances à 8,42 € ; Darcy 4 à 6,17 € ; Eldorado 2 à 7,00 € ; Cap Vert 0
Q2    2 lignes, à 10 % chacune
Q3    Dune : Deuxième partie, 3 cinémas
Q4    7 films
Q5    4 lignes : Dune 255, Parasite 200, puis Blade Runner 2049 et Les Tuche à 115
description.md, diagramme.md (Mermaid avec cardinalités) et README.md : règles métier, hypothèses justifiées, limites, et rappel de l'ordre d'exécution.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
   En me baladant dans le code, j ai trouvé que une séance pouvait etre plus remplie que la salle alors que ce n est normalement pas possible, et j ai aussi vu que 2 séances peuvent se chevaucher dans la même salle, alors que ce n est normalement pas possible non plus.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
Je n ai rien rejeté car il y  a beaucoup plus de de=étails dans les séances, les queries sont différentes et l ia a vraiment utilisé les cinémase dijon pour faire la seed, ce que je trouve intéressant car ce n est absolument pas la meme chose que ce que j ai mis dans mon projet.
5. **Ce que j'aurais dû préciser dans le prompt** :
J aurais du preciser la version de postgre SQL car il m a dit qu il avait utilisé la version 16 et pas la version 18, j aurai du lui préciser qu il aurait pu faire plus simple car je pense que quelques requetes qu il a utilisé sont trop complexe comparé au cours, avec des ntoions que l on a pas vu encore.
