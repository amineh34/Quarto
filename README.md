Quarto Swift

Moteur de jeu Quarto fonctionnant en ligne de commande.
🚀 Compilation & Lancement

Pour compiler tous les fichiers ensemble sous Linux et lancer le jeu :
Bash

swiftc cuarto/*.swift -o quarto && ./quarto

🛠 Utilisation

    Coordonnées : Saisir au format x y (ex: 1 2) avec des valeurs de 0 à 3.

    Sélection : Choisir l'index de la pièce (0 à 15) pour l'adversaire.

📌 Rappels techniques

    Types : Plateau et Piece sont des structs (recopiées à l'init du jeu).

    Accès : Le plateau étant private dans Jeu, l'affichage doit utiliser une méthode de lecture (getter) pour obtenir l'état à jour.

    Crash : Attention aux boucles de victoire qui dépassent l'index 3 (cause du Precondition failed).