import Foundation

/// Protocole définissant le comportement du plateau de Quarto.
public protocol PlateauProtocol {
    /// Invariant: Le plateau est de taille 4x4.
    /// est_vide: Plateau -> bool
    /// Renvoie vrai si si .count() == 0
    var estVide: Bool { get }

    /// count: Plateau -> int
    /// Renvoie le nombre de cases remplies sur le plateau.
    var count: Int { get }

    /// est_rempliPlateau: Plateau -> bool
    /// Renvoie vrai si le plateau est entièrement recouvert de pièces (count == 16).
    var estRempliPlateau: Bool { get }

    /// Accède à la case aux coordonnées données.
    /// Précondition : 0 <= line < 4, 0 <= column < 4.
    /// get : p[a,b].
    subscript(line: Int, column: Int) -> CaseProtocol { get }

    /// Modifie ce qu'il y a dans la case en (line, column).
    /// p[a,b] = Piece
    /// Précondition : La case doit être vide.
    mutating func placer(piece: PieceProtocol, at line: Int, column: Int)

    /// est_gagnant: Plateau x Int x Int -> bool
    /// Vérifie si la pièce placée aux coos données crée une ligne, colonne ou diagonale gagnante.
    /// Renvoie vrai si il existe un attribut qui est pareil pour les 4 pièces.
    func estGagnant(at line: Int, column: Int) -> Bool
}

public struct Plateau: PlateauProtocol {
    private var cases: [Case]

    /// Dimensions du plateau
    private let size = 4

    /// init: -> Plateau
    /// Crée un plateau vide de 16 cases vides.
    public init() {
        self.cases = Array(repeating: Case(), count: size * size)
    }

    public var estVide: Bool {
        return count == 0
    }

    public var count: Int {
        return cases.filter {
            $0.estRempliCase
        }.count
    }

    public var estRempliPlateau: Bool {
        return count == 16
    }

    /// Fonction pour trouver index avec coordonnées
    private func index(line: Int, column: Int) -> Int {
        precondition(line >= 0 && line < size, "Index de ligne hors limites")
        precondition(column >= 0 && column < size, "Index de colonne hors limites")
        return line * size + column
    }

    public subscript(line: Int, column: Int) -> CaseProtocol {
        return cases[index(line: line, column: column)]
    }

    public mutating func placer(piece: PieceProtocol, at line: Int, column: Int) {
        let idx = index(line: line, column: column)
        cases[idx].attribuer(piece: piece)
    }

    public func estGagnant(at line: Int, column: Int) -> Bool {

        // Ligne
        var piecesLigne: [Piece?] = []
        for c in 0 ..< size {
            piecesLigne.append(self[line, c].piece)
        }

        if verifierAlignement(pieces: piecesLigne) {
            return true
        }

        //Colonne
        var piecesColonne: [Piece?] = []
        for l in 0 ..< size {
            piecesColonne.append(self[l, column].piece)
        }

        if verifierAlignement(pieces: piecesColonne) {
            return true
        }

        // Diagonale
        if line == column {
            var piecesDiag1: [Piece?] = []
            for i in 0 ..< size {
                piecesDiag1.append(self[i, i].piece)
            }

            if verifierAlignement(pieces: piecesDiag1) {
                return true
            }
        }
        // Anti-Diagonale
        if line + column == size - 1 {
            var piecesDiag2: [Piece?] = []
            for i in 0 ..< size {
                piecesDiag2.append(self[i, size - 1 - i].piece)
            }

            if verifierAlignement(pieces: piecesDiag2) {
                return true
            }
        }

        return false
    }

    // On vérifie si toutes les pièces ont au moins une caractéristique commune
    private func verifierAlignement(pieces: [Piece?]) -> Bool {

        // Si nul, on prend pas la ligne
        for piece in pieces {
            if piece == nil {
                return false
            }
        }

        // on met tout à true, si on trouve contre exemple ca passe à false
        var toutGrand = true
        var toutPetit = true
        var toutClair = true
        var toutSombre = true
        var toutCarre = true
        var toutRond = true
        var toutRempli = true
        var toutVide = true

        for i in 0 ..< pieces.count {
            // deballage (parce que on vérifie nul avant)
            let p = pieces[i] !

    // Taille
    if p.estGrand == false {
    toutGrand = false
}
if p.estGrand == true {
    toutPetit = false
}

// Couleur
if p.estClair == false {
    toutClair = false
}
if p.estClair == true {
    toutSombre = false
}

// Forme
if p.estCarre == false {
    toutCarre = false
}
if p.estCarre == true {
    toutRond = false
}

// Remplissage
if p.estRempli == false {
    toutRempli = false
}
if p.estRempli == true {
    toutVide = false
}
}

// Si au moins une des caractéristiques est commune à toutes les pièces
if toutGrand || toutPetit || toutClair || toutSombre || toutCarre || toutRond || toutRempli || toutVide {
return true
}

return false
}
}
