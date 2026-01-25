/// Gère la logique et l'état de la partie.
/// Invariants: 16 = plateau.count + reserve.count (+ main des joueurs). nb_tour >= 0.

protocol JeuP {
    /// Requete pour récupérer le plateau courant.
    var plateau : Plateau { get }
    /// Joueur qui doit agir ce tour-ci.
    var joueur_actuel : Joueur { get }
    
    /// Nombre de tours écoulés.
    var nb_tour : Int { get }
    
    /// Liste des pièces non utilisées.
    /// - Precondition: nb_tour() != 0.
    var pieces_restantes : [Piece] { get }
    
    /// Vérifie l'état de fin de partie.
    /// - Precondition: nb_tour() >= 4.
    /// - Postcondition: Si true, la méthode tour() ne doit plus être appelée.
    func jeu_fini() -> (estFini: Bool, gagnant: Joueur?)
    
    /// Transfère une pièce de la réserve vers la main du joueur receveur.
    /// - Precondition: pieces_restantes().count > 0, !jeu_fini(), piece est dans la réserve.
    /// - Postcondition: La pièce est dans joueurReceveur.piece_en_main, retirée de pieces_restantes().
    mutating func donne_piece(piece: Piece, donneur: Joueur)
    
    /// Exécute un tour de jeu (Pose).
    /// - Precondition: !jeu_fini().
    /// - Postcondition: Modifie pieces_restantes, joueur_actuel, nb_tour. Peut modifier jeu_fini.
    mutating func tour(x: Int, y: Int)
}

struct Jeu : JeuP {

    //implémentation des variables strocké et privé et public 
    //correspond au joueurs 1 et 2
    private var j1 : Joueur

    private var j2 : Joueur
    //stockage de la position de la dernière pièce posée afin de vérifier la victoire
    private var positionDernierePiece : (x: Int, y: Int)
    //le reste sert à implémenter les variables et fonctions du protocole
    public private(set) var plateau : Plateau

    public private(set) var joueur_actuel : Joueur

    public private(set) var nb_tour : Int

    public private(set) var pieces_restantes : [Piece]

    //initialisation d'une nouvelle partie entre deux joueurs
    init(joueur1: Joueur, joueur2: Joueur) {
        self.j1 = joueur1
        self.j2 = joueur2
        self.plateau = Plateau()
        self.joueur_actuel = joueur1
        self.nb_tour = 0
        self.positionDernierePiece = (x: 0, y: 0)
        self.pieces_restantes = Array(repeating: Piece(estGrand: false, estClair: false, estCarre: false, estRempli: false), count: 16)
        for i in 0..<16{
            self.pieces_restantes[i] = Piece(estGrand: (i & 8 != 0), estClair: (i & 4 != 0), estCarre: (i & 2 != 0), estRempli: (i & 1 != 0))
        }
    }
    //vérifie si la partie est finie
    func jeu_fini() -> (estFini: Bool, gagnant: Joueur?) {
        let jeu_fini = plateau.estGagnant(line: positionDernierePiece.x, column: positionDernierePiece.y) || nb_tour >= 16
        if jeu_fini {
            let gagnant = joueur_actuel
            return (jeu_fini, gagnant)
        }
        return (jeu_fini, nil)
    }

    mutating func donne_piece(piece: Piece, donneur: Joueur) {
        // Retirer la pièce de la réserve
        var i : Int = 0
        //trouver la pièce dans la réserve
        //invarient : pour tout n < i la pièce donné n'est pas égale à piece voulu
        while i < pieces_restantes.count && pieces_restantes[i] != piece{
            i += 1
        }
        if i < pieces_restantes.count {
            //décaler les éléments pour supprimer la pièce
            for j in i..<(pieces_restantes.count - 1) {
                pieces_restantes[j] = pieces_restantes[j + 1]
            }
        }
        // Donner la pièce au joueur receveur
        if donneur.nom == j2.nom {
            j1.prend_la_piece(piece: piece)
            joueur_actuel = j1
        } else if donneur.nom == j1.nom {
            j2.prend_la_piece(piece: piece)
            joueur_actuel = j2  
        }
    }

    mutating func tour(x: Int, y: Int) {
        // Placer la pièce du joueur actuel sur le plateau
        if let piece = joueur_actuel.piece_en_main() {

            plateau.placer(piece: piece, line: x, column: y)

            positionDernierePiece = (x: x, y: y)

            // Retirer la pièce de la main du joueur actuel
            if joueur_actuel.nom == j1.nom {
                j1.perd_la_piece()
            } else {
                j2.perd_la_piece()
            }
            nb_tour += 1
        }
    }


}