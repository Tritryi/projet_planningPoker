![example workflow](https://github.com/Tritryi/projet_planningPoker/actions/workflows/ci.yaml/badge.svg)
# projet_planningPoker
Repository pour le projet d'application de planning poker du cours de Conception de Projets Agiles.

# Procédure Hello World et test
Suivre ces 3 commandes suffit à voir le "Hello world" et lancer un test qui fonctionne (cela ne comprend pas l'installation des package nécessaire comme symfony-cli)
```
git clone git@github.com:Tritryi/projet_planningPoker.git

scripts/buildapp.sh // Sur Linux

.\scripts\buildapp.bat // Sur Windows
```

# Format du backlog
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