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
        datetime date_heure_fin "NOT NULL, > début"
    }

    CINEMA ||--|{ SALLE : "possède (1..n)"
    SALLE ||--o{ SEANCE : "accueille (0..n)"
    FILM ||--o{ SEANCE : "est projeté dans (0..n)"
```

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->
