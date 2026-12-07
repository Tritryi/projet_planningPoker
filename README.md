![example workflow](https://github.com/Tritryi/projet_planningPoker/actions/workflows/ci.yaml/badge.svg)
# projet_planningPoker
Repository pour le projet d'application de planning poker du cours de Conception de Projets Agiles.

# Procédure lancement application
Utiliser ces scripts permet de faire tourner l'application sur sa machine (attention, certains packages notamment symfony-cli sont probablement à installer à côté)
```
scripts/buildapp.sh // Sur Linux

.\scripts\buildapp.bat // Sur Windows
```

# Format des fichiers JSON
## Backlog
```json
{
  "nomProjet": "nom du projet",
  "fonctionnalites": [
    { "id": 1, "titre": "fonctionnalité 1" },
    { "id": 2, "titre": "fonctionnalité 2" },
    ...
  ]
}
```
NB : Une fois le backlog estimé, un champ score sera ajouté à la fin de chaque fonctionnalité.

## Backlog final
```json
{
  "nomProjet": "nom du projet",
  "fonctionnalites": [
    { "id": 1, "titre": "fonctionnalité 1", "score": 1},
    { "id": 2, "titre": "fonctionnalité 2", "score": 2},
    ...
  ]
}
```

## Données de sauvegardes
```json
{
  "joueurs": [
    "Joueur 1",
    "Joueur 2"
    ...
  ],
  "currentFuncIndex": 1, // L'indexage de la fonctionnalité commence à 0
  "currentTurn": 1, // Le numéro du tour commence à 1
  "regle": "strict", // Choix entre strict et absolu 
  "backlog": {
    "nomProjet": "Bibliothèque en ligne",
    "fonctionnalites": [
      { 
        "id": 1, 
        "titre": "fonctionnalité 1", 
        "score": 1
      },
      { 
        "id": 2, 
        "titre": "fonctionnalité 2", 
        "score": null
      },
      ...
    ]
  }
}
```

# Documentation
Le fichier de rendu [`docs/retrospective.md`](https://github.com/Tritryi/projet_planningPoker/blob/main/docs/retrospectives.md) se trouve dans le même dossier que la documentation du code.
Pour la documentation nous avons utilisé phpdocumentor qui génère une documentation html automatiquement dans la CI. Nous avons également hébergé la documentation à l'aide de Github pages à [cette adresse](https://tritryi.github.io/projet_planningPoker/).

# Choix & limites

TODO
