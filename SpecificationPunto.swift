//  SpecificationPunto.swift
//  Projet Piscine 2025 - Polytech Montpellier
//  HALHALI Amine & BARTHELEMY Elliot

//  TYPE : COULEUR
// invariant : - Les couleurs choisis définitives
//  Définition : Ensemble fini des couleurs possibles pour les cartes et les joueurs.

//  TYPE : CARTE
// - invariant : - La valeur d'une carte doit être comprise entre 1 et 9 inclus.
//               - La couleur d'une carte doit être une des couleurs définies dans le type Couleur. 

/*
   init : Couleur x Int -> Carte
     Crée une nouvelle carte.
     Pre : valeur entre 1 et 9


   getCouleur : Carte -> Couleur
     Retourne la couleur de la carte.

   getValeur : Carte -> Int
     Retourne la valeur faciale de la carte.

   estSuperieure : Carte x Carte -> Bool
     Compare la valeur de deux cartes strictement.
     Post : Retourne Vrai si valeur1 > valeur2
*/


//  TYPE : POSITION
// invariant : - Les coordonnées doivent être comprises entre 0 et 5 inclus.

/*

   init : Int x Int -> Position
     Crée une position à partir de coordonnées.

   X : Position -> Int
     Retourne l'abscisse.

   Y : Position -> Int
     Retourne l'ordonnée.

   estAdjacente : Position x Position -> Bool
     Vérifie si deux positions se touchent



//  TYPE : PLATEAU
// invariant : - Le plateau ne peut pas contenir plus de 36 cartes (6x6).
//             - Il n'y a qu'une seule carte visible par position.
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
               - La case est vide ou La case est occupée par une carter de valeur inférieure et de couleurs différentes.
               - L'ajout de cette position ne doit pas rendre la taille supérieure à 6x6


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
// invariant : - Le joueur possède une couleur unique.
//             - 0 < nombre de cartes <= 18
//             - Les cartes du joueur sont toutes de la couleur du joueur.
/*

   init : Couleur -> Joueur
     Crée un joueur avec une pioche complète et mélangée.
     Pre : la couleur est valide et unique pour chaque joueur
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
// invariant : - Le score de chaque joueur est entre 0 et 2 inclus.
//             - Un des deux joueurs est toujours le joueur courant.
//             - Il y a toujour 2 joueurs distincts.
/*

   init : String x String -> Partie
     Initialise une nouvelle partie entre deux joueurs avec leurs noms.
     Pre : chaines de de caractères non vide et distinctes pour les noms des joueurs
     Post : Score J1 = 0, Score J2 = 0.
     Post : Manche 1 prête à démarrer.
     Post : Plateau vide.

   joueurCourant : Partie -> Joueur
     Retourne le joueur qui doit jouer le tour actuel.

   plateauCourant : Partie -> Plateau
     Retourne le plateau courant

   scoreJoueur : Partie x Couleur -> Int
     Retourne le nombre de manches gagnées par un joueur.
     Post : 0 <= score <= 2

   jouerTour : Partie x Position -> Partie
     Le joueur courant joue son tour.
     Pre  : le coup est valide
     Post : - La carte du joueur est posée sur le plateau.
            - Le joueur courant a sa carte retirée de sa pioche.
            - Le tour passe à l'autre joueur (sauf victoire).

   resultatManche : Partie -> Joueur | Vide
     Analyse plateau pour savoir si la manche est finie.
     Post : Retourne le joueur gagnant si un joueur a gagné (aUnAlignement).
     Post : Retourne le joueur ayant le plus de ligne de 3 si l'un des joueurs n'a plus de cartes ou que le plateau est plein.
     Post : Retourne le joueur gagnant en cas d'égalité si les deux joueurs ont le même nombre de lignes de 3 mais que la plus petite somme des points d'une meme ligne de 3 d'un des joueurs est plus petite.
     Post : Retourne Vide si égalité parfaite (probabilité extremement faible).

   nouvelleManche : Partie x Joueur -> Partie
     Prépare le jeu pour la manche suivante.
     Post : Si un gagnant est donné, son score +1.
     Post : Le plateau est vidé.
     Post : La plus haute carte du gagnant est posée au centre.
     Post : Le perdant commence.
     Post : Nouvelles pioches pour les joueurs.
     Post : Le joueur qui commence change

   estPartieGagnee : Partie -> Joueur | Vide
     Vérifie si la partie complète est terminée.
     Pre : au moins une manche jouée.
     Post : joueur gagne si score = 2.
     Post : Retourne Vide sinon.
*/

/*
Scénario :
    Une partie est initialisée entre deux joueurs.
    Les joueurs peuvent choisir leur couleur.

    Une manche se lance :

      Chaque joueur se voit distribuer une pioche de 18 cartes de sa couleur.
      Le plateau est vide.

      Les joueurs peuvent commencer à jouer à tour de rôle :
        Tour d'un joueur :
        Le joueur courant regarde la carte au sommet de sa pioche.
        Le joueur choisit une position valide sur le plateau pour poser la carte.
        La carte est posée sur le plateau, recouvrant éventuellement une carte existante.
        La carte est retirée de la pioche du joueur.
        Le tour passe à l'autre joueur.
        Après chaque tour, le plateau est vérifié pour un alignement de 5 cartes de la même couleur.
        Fin de manche :
        Lorsqu'un joueur aligne 5 cartes de sa couleur, il remporte la manche et son score augmente de 1.
        Si le plateau est plein ou si un joueur n'a plus de cartes, la manche se termine.

    La partie continue jusqu'à ce qu'un joueur atteigne un score de 2, remportant ainsi la partie.
*/