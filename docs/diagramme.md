# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA {
        int id_cinema PK
        string nom "NOT NULL"
    }

    SALLE {
        int id_salle PK
        int id_cinema FK "NOT NULL"
        string nom "NOT NULL, unique par cinéma"
    }

    FILM {
        int id_film PK
        int annee_sortie "NOT NULL"
        string nom "NOT NULL"
        int duree_minutes "NOT NULL, > 0"
        string genre "NOT NULL"
    }

    SEANCE {
        int id_seance PK
        int id_salle FK "NOT NULL"
        int id_film FK "NOT NULL"
        decimal prix "NOT NULL, >= 0"
        int places_réservées "places maximum de la salle"
        datetime date_heure_debut "NOT NULL"
    }

    CINEMA ||--|{ SALLE : "possède (1..n)"
    SALLE ||--o{ SEANCE : "accueille (0..n)"
    FILM ||--o{ SEANCE : "est projeté dans (0..n)"
```

## Cardinalités
Un cinéma possède une ou plusieurs salles, mais une salle est dans un seul cinéma.
Une salle peut accueillir 1, plusieurs voir pas de séances.
Une séance a lieu dans 1 salle
Un film ne peut avoir aucune ou plusieurs séances
Une séance projette un seul film
