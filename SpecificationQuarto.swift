//types:
// Jeu
// Plateau,
// Case,
// Pièce,
// Joueur


___________________________________________________
//spécification Case:


//init: ->Case
//crée une case vide
//postcond: init().est_rempliCase()==false


// est_rempli_case: Case-> bool
//(Renvoi true si il ya une piece sur la Case)
//Exemple: c.est_rempli_case()==true


//attribuer: Case x Piece -> Case
//Precond: !est_rempli_case()
//Postcond: change le résultat de contient()
//Exemple: c.attribuer(p)


// contient: Case-> Pièce?
//(renvoi la pièce posé sur le carreau, si elle existe sinon nil)
//Exemple c.contient()== p1 (Pièce)


___________________________________________________
//spécification Plateau:
//Invariant: le plateau à une forme 4 x 4 et est rempli quand il ya 16 pièces dessus (cad 0<= .count() <=16 )
//Une pièce placée ne sera jamais retiré


// init: -> Plateau
// Crée un plateau, vide, composé de 16 cases.
//Postcond: init().est_vide()==true


// [,]: Plateau x Int x Int -> Case
//(donne ce qu’il ya dans cette case)
//Precond: les coordonnées données sont tel que 0 <= coordonnee < 4, sinon montre un message d’erreur
//Exemple: p[a,b]== c1 (Carreau)


// [,]: Plateau x Int x Int x Pièce -> Plateau
//(permet de modifier ce qu’il ya à cette case (de la remplir, pas de remplacer une piece), change le résultat de est_vide, count, peut changer le résultat de est_rempliPlateau)
//Exemple: p[a,b] = P1 -> p[a,b]==p1


// est_vide:Plateau -> bool
//(true si et seulement si .count()==0)
//Exemple: est_vide(Plateau.init())==true


// count: Plateau -> int
//renvoie le nombre de cases remplies dans le plateau
//Exemple: p.count() ==3


//est_gagnant: Plateau x Int x Int  -> bool
//verifie si la nouvelle pièce placée en les coordonnées donné en paramètre, vas créer une ligne, colonne ou diagonale gagnante.
//Renvoie true SI ET SEULEMENT SI il existe un attribut (Taille, //Couleur, Forme ou Remplissage) qui est IDENTIQUE pour les 4 pièces simultanément
//PreCond: est_gagnant(0,1) a une pièce qui vient d'être placé)
// Exemple: p.est_gagnant(0,0)==true


//est_rempliPlateau: Plateau -> bool
//(true si le plateau est entièrement recouvert de pièces, cad si .count() ==16 , false sinon)
//Exemple: p.est_rempliPlateau()==true


___________________________________________________
//spécification Joueur:


//init()
//crée un joueur à la main vide
//postcond: init().piece_en_main() est nil


//get_nom: Joueur -> char[]
//(Donne le nom du joueur)
//Exemple: j.getnom() donne le nom


//set_nom: Joueur x char[] -> Joueur
//(Etablie le nom du joueur)
//Exemple: j.setnom(“Romain”)


//pièce_en_main: Joueur -> Pièce?
//(Donne la pièce que le joueur a, nil s’il n’en a pas)
//Exemple: j.pièce_en_main()==p1


//prend_la_piece: Joueur x Piece -> Joueur
//(Le joueur prend cette piece en main)
//Precond: piece_en_main a pour resultat nil
//Postcond: j.prend_la_piece(p1) -> piece_en_main a pour resultat p1
//Exemple: j.prend_la_piece(p1)


//perd_la_piece: Joueur->Joueur
//(Le joueur perd sa piece et n’a plus rien en main)
//Precond: piece_en_main a pour resultat une piece
//Postcond: piece_en_main a pour resultat nil
//Exemple: j.perd_piece()


___________________________________________________
//spécification Jeu:
//Invariant:
//toutes les pieces du jeu sont différentes les une des autres (aucune avec 4 même attribut)
//nb_tour >0
//16= plateau.count() + pieces_restantes().count() (+1 si un des deux joueur a une piece en main)


// init: Joueur x Joueur x [piece] x Plateau -> Jeu
// Initialise le jeu avant son premier tour
//Postcond: j.nb_tour()==0, joueur_actuel a une valeur


//joueur_actuel: Jeu -> Joueur
//( Renvoi le joueur qui joue ce tour, càd celui qui pose la pièce puis en donne une)
//Exemple: j.joueur_actuel()==j1


//donne_piece: Jeu x Piece x Joueur x Joueur -> Jeu
//(un joueur fait passer une piece de la réserve à la main de l’autre joueur)
//Precondition: pieces_restantes().count > 0, !jeu_fini, la piece donné est une que renvoie pieces_restantes)
//Postcond: La pièce est dans joueur.pieces_en_main, change le résultat de pieces_restantes, la Piece donné sera retiré du résultat de piece_restantes
//Exemple: j.donne_piece(p1,j1,j2)


//pieces_restantes: Jeu -> [Piece]
//(renvoie les pièces pas encore utilisés,
//Precond: j.nb_tour!=0)
//Exemple: j.pieces_restantes()==tab


//tour: Jeu x int x int -> Jeu
//le joueur actuel, pose la pièce dans sa main à l’endroit qu’il choisit (les coordonnées en paramètres) et donne une des pièces restante à l’autre joueur, mais seulement s’il n’a pas gagné et que le plateau n’est pas rempli. Puis change de joueur.
//Pre_cond: !jeu_fini,
//Postcond: modifie le resultat de pieces_restantes, joueur_actuel, nb_tour, et peut modifier le resultat de jeu_fini si le plateau est rempli ou que quelqu’un a gagné.
//Exemple: j.tour()


//nb_tour: Jeu -> Int
//(Donne le numéro du tour)
//Exemple: j.nb_tour==i (i est un entier)


//jeu_fini: Jeu -> bool x Joueur?
//j.jeu_fini==(true,joueur2) signifie que le jeu est fini et gagné par le joueur 2, true si le plateau est remplie ou un joueur a gagné, si égalité, renvoie nil à la place d’un joueur.
//Precond: nb_tour>=4
//Postcond: si renvoie un true, tour ne doit pas se lancer
//Exemple: j.jeu_fini()==(true,j1)


___________________________________________________
//spécification Piece:
//Invariant:
//pour une même pièce déjà créé, le résultat de ces fonctions sera toujours le même


//init: Bool x Bool x Bool x Bool -> Piece
//Initiliase une piece et toute ses caractèristiques
//Postcond: est_grand, est_clair, est_carre, est_rempli, ont un résultat


//est_grand: Piece -> bool
//Exemple: p.est_grand()==true


//est_clair: Piece -> bool
//Exemple: p.est_clair()==true


//est_carre: Piece -> bool
//Exemple: p.est_carre()==true


//est_rempli: Piece -> bool
//Exemple: p.est_rempli()==true


___________________________________________________
//Scénario utilisation: Tour de jeu standard

/*
Contexte :
- La partie est en cours (init a déjà été fait).
- C'est au tour du Joueur 1 (“Christophe").
- Christophe a déjà la pièce P1 (Ronde/clair) dans sa main (vérifiable via j.pièce_en_main).
- Le plateau a une case libre en (0,0).

Étape 1 : Pose de pièce
Christophe décide de jouer en (0,0).
Vérification : p.est_vide(0,0) renvoie true.
Action : p[0,0] = P1 (La pièce est placée sur le plateau).
Mise à jour Joueur : Christophe.perd_la_piece() (Il n'a plus rien en main).

Étape 2 : Vérification de Victoire

p.est_gagnant(L1) est appelé.
   -Renvoie false (la nouvelle pièce n'a pas créé de ligne avec des attribut commun identique).
   -Le jeu continue.

Étape 3 : Choix de la prochaine pièce
Christophe consulte j.pieces_restantes() pour voir les choix.
Christophe choisit la pièce P2 (Carrée/sombre) pour Vincent.
j.donne_piece(P2, Christophe, Vincent) est appelé.
   -P2 est retirée de pieces_restantes.
   -Vincent.prend_la_piece(P2).

Étape 4 : Fin du tour
j.tour() est appelé.
    -Vérifie que le jeu n'est pas fini.
    -Incrémente nb_tour.
    -Change joueur_actuel : c'est maintenant à Vincent.
*/

