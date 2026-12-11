![example workflow](https://github.com/Tritryi/projet_planningPoker/actions/workflows/ci.yaml/badge.svg)
# projet_planningPoker
Projet application web permettant de simuler une partie de planning poker sur une seule et unique machine. Deux modes de jeux disponibles : strict et majorité absolue. L'application tourne entièrement sur Symfony et les structures de fichier à utiliser sont dans [./exemples](https://github.com/Tritryi/projet_planningPoker/tree/main/exemples)

# Procédure lancement application
Utiliser ces commandes dans l'ordre pour lancer l'application et/ou les tests.
```
git clone git@github.com:Tritryi/projet_planningPoker.git
cd projet_planningPoker
sudo scripts/buildapp.sh
cd code
composer install
symfony server:start
firefox 127.0.0.1:8000 (ou simplement ouvrir le navigateur)
```
Procédure testée sur une machine Debian 13 neuve ✅

# Quelques détails sur l'arborescence
Ci-dessous les points de l'arborescence qui diffèrent légérement dans notre projet de par l'utilisation de Symfony.
```
.
├── README.md             
├── AI_LOG.md             
├── src/ ...              # chez nous : code/src/ pour les fichiers php
├── tests/ ...            # chez nous : code/tests/, seul code/tests/Controller/PartieControllerTest/php contient des tests
├── exemples/             
├── rendus/               
├── docs/                 # contient toute la doc de phpDocumentor
│   ├── adr/              # ADR-01 et ADR-02 (au moins)
│   ├── retrospectives.md 
│   └── rapport.pdf       
└── fichier(s) de CI      # dans .github/workflows/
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
Pour la documentation, nous avons utilisé phpdocumentor qui génère une documentation html automatiquement dans la CI. Nous avons également hébergé la documentation à l'aide de Github pages à [cette adresse](https://tritryi.github.io/projet_planningPoker/).

# Choix & limites

Pour le développement de ce projet, nous avons décidé de réaliser une application web à l'aide de Symfony. </br>
Utiliser Symfony pour le développement, nous a permis de partir sur des bases communes, ayant tous deux déjà eu une expérience de développement en PHP avec Framework. De plus, L'utilisation de Symfony nous a permis de pouvoir mieux segmenter le code en adoptant une architecture MVC. Ainsi, nous avons pu aisément séparer la partie logique de l'application avec les entités et les controllers et la partie affichage avec les templates twig. Cela sans avoir besoin d'avoir une application dédiée pour le back-end et une pour le front-end. </br>
Finalement, en plus de nous permettre d'avoir une architecture fiable pour l'application, Symfony nous a simplifié la partie de tests, PHPUnit étant inclu nativement.

Quelques limites du projet seraient notamment vis-à-vis de sa mise en place. En effet, Symfony ne permettant pas de créer des exécutables, si quelqu'un souhaite seulement utiliser l'application, il devra tout de même installer les paquets nécessaires au développement sur Symfony (PHP, composer et Symfony CLI). </br>
Une autre serait de ne pas avoir pour le moment pu déployer l'application en ligne. L'application tournant en local, nous perdons un petit peu le principe du fonctionnement classique du client/serveur des applications web. De plus, si à l'avenir, nous souhaitons faire fonctionner l'application avec une base de données, l'hébergement serait quelque chose de primordial. </br>
Finalement, une dernière limite serait par rapport à la mise en multijoueur du jeu. Symfony fonctionnant avec PHP, les scripts ne s'exécutent pas en temps réel. Ce principe aurait rendu laborieux la mise en place d'un système multijoueur même avec l'implémentation de technologies JS comme les sockets.
