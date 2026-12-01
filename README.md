# Tabar3 – Application mobile de dons

## 1. Présentation du projet

Tabar3 est une application mobile développée avec Flutter et Dart. Elle vise à faciliter la mise en relation entre les utilisateurs et les centres bénéficiaires de dons.

L'application permet de consulter les centres, rechercher et filtrer les informations, gérer les favoris et préparer des rendez-vous à travers une interface simple et intuitive.

## 2. Objectifs du projet

- Faciliter la consultation des centres.
- Simplifier la préparation des rendez-vous.
- Permettre la recherche et le filtrage des centres.
- Gérer les centres favoris.
- Sauvegarder les données localement.
- Intégrer une API REST pour récupérer les données des centres.

## 3. Fonctionnalités réalisées

### EF1 – Interfaces de l'application

L'application contient plusieurs écrans :

- **Accueil :** affichage des centres.
- **Détail Centre :** informations sur un centre.
- **Rendez-vous :** formulaire avec validation.
- **Confirmation :** résultat du rendez-vous.
- **Historique :** consultation des rendez-vous.
- **Favoris :** affichage des centres favoris.
- **Données API :** affichage des centres récupérés depuis une API REST.

### EF2 – Navigation et transmission des données

Navigation entre les écrans avec transmission des informations du centre sélectionné.

### EF3 – Formulaire avec validation

Un formulaire permet de saisir les informations nécessaires à la préparation d'un rendez-vous.

### EF4 – Retour de résultat

Le résultat de la confirmation est transmis à l'écran précédent grâce à Navigator.

### EF5 – Gestion d'état avec Provider

Provider permet de partager et gérer les centres favoris et les rendez-vous entre plusieurs écrans.

### EF6 – Intégration d'une API REST

L'application utilise le package HTTP pour récupérer les données JSON depuis GitHub.

FutureBuilder permet de gérer :
- L'état de chargement.
- Les erreurs.
- L'affichage des données reçues.

### EF7 – Persistance locale

SharedPreferences permet de sauvegarder les favoris et les rendez-vous localement.

### EF8 – Recherche et filtrage

L'utilisateur peut rechercher un centre et filtrer les résultats selon le gouvernorat.

## 4. Technologies utilisées

- Flutter
- Dart
- Material Design 3
- Provider
- SharedPreferences
- HTTP
- REST API
- JSON
- Git et GitHub

## 5. Structure du projet

```text
lib/
├── data/
├── models/
├── providers/
├── screens/
├── services/
├── widgets/
├── screenshots/
├── centres.json
└── main.dart
```

- `models/` : modèles des données.
- `data/` : données locales.
- `providers/` : gestion de l'état partagé.
- `screens/` : interfaces de l'application.
- `services/` : communication avec l'API.
- `widgets/` : composants réutilisables.
- `screenshots/` : captures d'écran.
- `centres.json` : données JSON des centres.

## 6. Captures d'écran

### Accueil
![Accueil](lib/screenshots/accueil.png)

### Détail Centre
![Détail Centre](lib/screenshots/detail_centre.png)

### Rendez-vous
![Rendez-vous](lib/screenshots/rendezvous.png)

### Confirmation
![Confirmation](lib/screenshots/confirmation.png)

### Historique
![Historique](lib/screenshots/historique.png)

## 7. Installation et exécution

1. Cloner le dépôt GitHub.
2. Ouvrir le projet dans VS Code ou Android Studio.
3. Exécuter :

```bash
flutter pub get
```

4. Lancer l'application :

```bash
flutter run
```

## 8. Données et API

Les données des centres sont stockées dans un fichier JSON hébergé sur GitHub et récupérées à travers une requête HTTP.

Les informations affichées constituent des données de démonstration et doivent être vérifiées auprès de sources officielles avant toute utilisation réelle.

## 9. Réalisation du projet

Projet réalisé individuellement dans le cadre de l'atelier de développement mobile multiplateforme.

## 10. État d'avancement

Les principales fonctionnalités demandées ont été intégrées :