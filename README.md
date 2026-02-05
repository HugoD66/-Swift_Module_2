# TP2 – Card Game

## Description
Petit jeu de cartes en ligne de commande (variante du jeu **“War / Bataille”**).
Le programme s’exécute via Swift Package Manager, avec un point d’entrée centralisé pour éviter le code top-level.

## Contexte
Module Swift — **Auteur : Hugo Dessauw**  
Projet réalisé dans le cadre du cours de Swift.

## Prérequis
- Swift installé (Linux / macOS / Windows)

## Exécution
Ouvrir un terminal à la racine du projet (là où se trouve `Package.swift`), puis lancer :

    swift run

## Règles du jeu (résumé)
- Le paquet de cartes est mélangé puis distribué équitablement aux deux joueurs.
- À chaque manche, chaque joueur joue une carte.
- La carte la plus haute remporte la manche et rapporte **1 point**.
- En cas d’égalité, une **War** est déclenchée :
  - Chaque joueur brûle 3 cartes (défaussées).
  - Une 4ᵉ carte est jouée et comparée.
  - En cas de nouvelle égalité, le processus est répété.
  - Si un joueur n’a plus assez de cartes pour continuer, l’autre gagne automatiquement la war.
- La partie se termine lorsqu’un joueur n’a plus de cartes.

## Structure des fichiers
- `Package.swift`  
  Configuration du projet via Swift Package Manager.

- `Sources/TP2/CardGamePackage.swift`  
  Point d’entrée de l’application (`@main`).

- `Sources/TP2/CardGameManager.swift`  
  Orchestration du jeu et lancement de la simulation.

- `Sources/TP2/Game.swift`  
  Logique du jeu : distribution des cartes, manches et gestion des wars.

- `Sources/TP2/Deck.swift`  
  Gestion du paquet de cartes : génération, mélange et tirage.

- `Sources/TP2/Card.swift`  
  Modèles `Suit`, `Rank` et `Card` avec affichage et comparaisons.

- `Sources/TP2/Player.swift`  
  Protocole définissant le comportement commun des joueurs.

- `Sources/TP2/HumanPlayer.swift`  
  Implémentation d’un joueur humain.

- `Sources/TP2/AIPlayer.swift`  
  Implémentation d’un joueur contrôlé par l’ordinateur.

- `Sources/TP2/CardArrayExtensions.swift`  
  Extensions utilitaires pour les tableaux de cartes.

## Licence
Usage pédagogique uniquement.
