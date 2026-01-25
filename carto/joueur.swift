/// Représentation d'un participant au jeu capable de tenir une pièce en main.

protocol JoueurP {

    /// Nom identifiant le joueur.
    /// Équivalent à get_nom et set_nom dans la spécification.
    var nom: String { get set }
    
    /// Donne la pièce que le joueur a en main.
    /// - Returns: La pièce actuelle ou `nil` s'il n'en a pas.
    func piece_en_main() -> Piece?
    
    /// Le joueur prend une pièce en main.
    /// - Precondition: `piece_en_main()` doit être `nil`.
    /// - Postcondition: `piece_en_main()` renvoie la pièce passée en paramètre.
    mutating func prend_la_piece(piece: Piece)
    
    /// Le joueur perd sa pièce et n'a plus rien en main.
    /// - Precondition: `piece_en_main()` ne doit pas être `nil`.
    /// - Postcondition: `piece_en_main()` devient `nil`.
    mutating func perd_la_piece()
}

struct Joueur: JoueurP {
    
    public var nom: String
    private var piece: Piece?

    /// Initialise un joueur avec une main vide.
    /// - Postcondition: `piece_en_main()` est `nil`.
    public init(nom: String = "") {
        self.nom = nom
        self.piece = nil
    }

    /// Renvoie la pièce posée dans la main du joueur, si elle existe.
    /// - Returns: La `Pièce` ou `nil`.
    public func piece_en_main() -> Piece? {
        return self.piece
    }

    /// Attribue une pièce à la main du joueur.
    /// - Parameter piece: La pièce à prendre.
    /// - Note: Conformément à la spécification, cette méthode change le résultat de `piece_en_main`.
    public mutating func prend_la_piece(piece: Piece) {
        // Optionnel : assert(self.piece == nil, "Le joueur a déjà une pièce")
        self.piece = piece
    }

    /// Supprime la pièce de la main du joueur.
    /// - Note: Conformément à la spécification, après cet appel, `piece_en_main` renvoie `nil`.
    public mutating func perd_la_piece() {
        // Optionnel : assert(self.piece != nil, "Le joueur n'a aucune pièce à perdre")
        self.piece = nil
    }
}