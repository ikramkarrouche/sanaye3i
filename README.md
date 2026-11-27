Sanaye3i — Annuaire local des artisans
Application mobile Flutter qui permet de trouver un artisan (plombier, électricien, peintre...) par métier et par ville, et de l'appeler en un clic.

Fonctionnalités
Accueil & Recherche : recherche par métier, filtre par ville, grille de catégories avec icônes
Liste des artisans : nom, métier et ville, avec un bouton « Appeler » qui ouvre le composeur
Fiche détail : nom complet, métier, téléphone cliquable, zone d'intervention et services proposés
Base de données locale : 40 artisans fictifs (8 métiers, 5 villes) chargés depuis un fichier JSON
Technologies
Flutter / Dart
JSON local (assets/data/artisans.json), en lecture seule
Package url_launcher pour ouvrir le composeur téléphonique
Structure du projet
lib/models : modèle de données Artisan
lib/data : ArtisanRepository, lecture et filtrage du JSON
lib/screens : les 3 écrans (accueil, liste, détail)
lib/utils : fonction appeler()
Lancer le projet
Installer Flutter et Android Studio
Cloner le dépôt : git clone https://github.com/ikramkarrouche/sanaye3i.git
Installer les dépendances : flutter pub get
Démarrer un émulateur Android puis lancer : flutter run
Télécharger l'APK
L'APK est disponible dans la section Releases du dépôt.

Équipe
[ikram karrouche] — données, structure du projet, intégration
[zahira sakhsoukhi] — écran Accueil
[chaimae kharbache] — écran Liste des artisans
[hamza mouahab] — fiche détail et documentation