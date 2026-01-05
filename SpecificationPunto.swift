//  SpecificationPunto.swift
//  Projet Piscine 2025 - Polytech Montpellier

//  TYPE : CARTE

/*
   init : Couleur x Int -> Carte
     Crée une nouvelle carte.
     Pre : valeur entre 1 et 9


   getCouleur : Carte -> Couleur
     Retourne la couleur de la carte.

   getValeur : Carte -> Int
     Retourne la valeur faciale de la carte.

   estSuperieure : Carte x Carte -> Bool
     Compare la valeur de deux cartes.
     Post : Retourne Vrai si valeur1 > valeur2
*/


//  TYPE : POSITION

/*

   init : Int x Int -> Position
     Crée une position à partir de coordonnées.

   getX : Position -> Int
     Retourne l'abscisse.

   getY : Position -> Int
     Retourne l'ordonnée.

   estAdjacente : Position x Position -> Bool
     Vérifie si deux positions se touchent



//  TYPE : PLATEAU

/*

   init : -> Plateau
     Crée un plateau vide.
     Post : estVide(init()) == Vrai
     Post : nbCartes(init()) == 0

   estVide : Plateau -> Bool
     Indique si aucune carte n'a encore été posée.

   carteAuSommet : Plateau x Position -> Carte | Vide
     Récupère la carte visible à une position donnée.
     Post : Retourne la carte au sommet si la position est occupée.
     Post : Retourne Vide si la position est libre.

   estOccupee : Plateau x Position -> Bool
     Indique si une case contient au moins une carte.
     Post : Retourne Vrai si carteAuSommet(p, pos) != Vide


   estCoupValide : Plateau x Position x Carte -> Bool
     Vérifie si une carte peut être légalement posée à une position donnée.
     Post : Retourne Vrai si et seulement si TOUTES les conditions suivantes sont réunies :
               - Le plateau est vide ou la position est adjacente à au moins une carte déjà posée.
               - La case est vide.
               - La case est occupée par une carter de valeur inférieure.
               - L'ajout de cette position ne doit pas rendre lataille supérieure à 6x6

   aUnAlignement : Plateau x Couleur -> Bool
     Vérifie la victoire d'une manche.
     Post : Retourne Vrai si il existe une séquence de 5 cartes
            de la couleur donnée (Ligne, Colonne ou Diagonale) visibles au sommet.


   poserCarte : Plateau x Position x Carte -> Plateau
     Place une carte sur le plateau.
     Pre  : le coup est valide
     Post : la carte au sommet de la position est la nouvelle carte
     Post : Si la case était occupée, l'ancienne carte est recouverte
     Post : Les autres cases du plateau restent inchangées.
*/



//  TYPE : JOUEUR

/*

   init : Couleur -> Joueur
     Crée un joueur avec une pioche complète et mélangée.
     Post : le joueur a une couleur.
     Post : le joueur a 18 cartes.

   getCouleur : Joueur -> Couleur
     Retourne la couleur du joueur.

   aDesCartes : Joueur -> Bool
     Indique si la pioche du joueur n'est pas vide.

   prochaineCarte : Joueur -> Carte | Vide
     Permet de voir la carte que le joueur doit jouer.
     Post : Retourne Vide si la pioche est vide.

   retirerCarteJouee : Joueur -> Joueur
     Retire la carte du dessus de la pioche.
     Pre  : le joueur a des cartes
     Post : une carte de moins dans la pioche
     Post : la prochaineCarte change.
*/


//  TYPE : PARTIE

/*

   init : String x String -> Partie
     Initialise une nouvelle partie entre deux joueurs avec leurs noms.
     Post : Score J1 = 0, Score J2 = 0.
     Post : Manche 1 prête à démarrer.
     Post : Plateau vide.

   joueurCourant : Partie -> Joueur
     Retourne le joueur qui doit jouer le tour actuel.

   plateauCourant : Partie -> Plateau
     Retourne le plateau courant

   scoreJoueur : Partie x Couleur -> Int
     Retourne le nombre de manches gagnées par un joueur.

   jouerTour : Partie x Position -> Partie
     Le joueur courant joue son tour.
     Pre  : le coup est valide
     Post : - La carte du joueur est posée sur le plateau.
            - Le joueur courant a sa carte retirée de sa pioche.
            - Le tour passe à l'autre joueur (sauf victoire).

   resultatManche : Partie -> Resultat
     Analyse plateau pour savoir si la manche est finie.
     Post : Retourne victoire pour un couleur si elle a gagné (aUnAlignement).
     Post : Retourne egalité si plateau plein ou plus de cartes.
     Post : Retourne continue.

   nouvelleManche : Partie x Couleur -> Partie
     Prépare le jeu pour la manche suivante.
     Post : Si un gagnant est donné, son score +1.
     Post : Le plateau est vidé.
     Post : Nouvelles pioches pour les joueurs.
     Post : Le joueur qui commence change

   estPartieGagnee : Partie -> Joueur | Vide
     Vérifie si la partie complète est terminée.
     Post : joueur gagne si score = 2.
     Post : Retourne Vide sinon.

