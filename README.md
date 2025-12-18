# SleepSaver - Application de Suivi de Sommeil

 SleepSaver  est une application mobile développée avec  Flutter  permettant aux utilisateurs de suivre leurs habitudes de sommeil, d'enregistrer leurs nuits et de visualiser des statistiques détaillées pour améliorer leur hygiène de vie.

## Fonctionnalités Principales

 L'application répond aux besoins suivants :
  Saisie Manuelle :  Enregistrement de l'heure de coucher et de l'heure de réveil
  Calcul Automatique :  L'application calcule automatiquement la durée de sommeil pour chaque session.
  Historique :  Visualisation de toutes les nuits enregistrées sous forme de liste.
  Persistance des Données :  Sauvegarde locale et durable grâce à une base de données  SQLite.
  Statistiques :  Tableau de bord affichant la moyenne globale, la moyenne hebdomadaire et la meilleure nuit.
  Gestion :  Possibilité de supprimer une session erronée.

## Technologies Utilisées

 Ce projet est conçu pour être performant et maintenable

  Langage :  Dart
  Framework :  Flutter (Cross-platform)
  Base de données :  SQLite (via le package `sqflite`)
  Architecture :  Séparation des couches (UI, Modèles, Base de données, Services).

## Structure du Projet

L'architecture du code est organisée pour faciliter la lecture et l'évolution :


lib/
├── database/
│   └── database_helper.dart    # Gestion de la connexion SQLite et requêtes CRUD
├── models/
│   ├── sleep_session.dart      # Modèle de données pour une nuit
│   └── sleep_stats.dart        # Modèle de données pour les statistiques
├── services/
│   └── statistics_manager.dart # Logique métier pour le calcul des stats
├── ui/
│   ├── home_screen.dart        # Écran principal (Navigation + Cadre)
│   ├── history_view.dart       # Vue de la liste des nuits (Historique)
│   ├── stats.dart              # Écran du tableau de bord statistique
│   └── add_session_screen.dart # Formulaire d'ajout d'une nuit
└── main.dart                   # Point d'entrée de l'application

Etape pour lancer l'app : 
1-avoir le sdk de flutter installé

2-installer les packages
 sqflite, 
 path,
 intl,
 Avec les commandes :
 flutter pub add sqflite
 flutter pub add path
 flutter pub add intl

3-lancer l'app avec 
 flutter run 
