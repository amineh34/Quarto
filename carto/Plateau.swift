import Foundation

// Protocole définissant le comportement du plateau de Quarto.
public protocol PlateauProtocol {
    // Invariant: Le plateau est de taille 4x4.
    var estVide: Bool { get }
    var count: Int { get }
    var estRempliPlateau: Bool { get }

    subscript (line: Int, column: Int) -> Case { get }

    mutating func placer(piece: Piece, line: Int, column: Int)

    func estGagnant(line: Int, column: Int) -> Bool
}

public struct Plateau: PlateauProtocol {
    private var cases: [Case]
    private let size = 4
    public private(set) var count: Int

    public init() {
        self.cases = Array(repeating: Case(), count: size * size)
        self.count = 0
    }

    public var estVide: Bool {
        return count == 0
    }

    public var estRempliPlateau: Bool {
        return count == 16
    }

    private func index(line: Int, column: Int) -> Int {
        precondition(line >= 0 && line < size, "Index de ligne hors limites")
        precondition(column >= 0 && column < size, "Index de colonne hors limites")
        return line * size + column
    }

    public subscript(line: Int, column: Int) -> Case {
        return cases[index(line: line, column: column)]
    }

    public mutating func placer(piece: Piece, line: Int, column: Int) {
        let idx = index(line: line, column: column)
        cases[idx].attribuer(piece: piece)
        count += 1
        print(count)
    }

    public func estGagnant(line: Int, column: Int) -> Bool {
        // Ligne
        var piecesLigne: [Piece?] = []
        // Invariant : le tableau piecesLigne contient les pièces situées aux coordonnées line,0 à line,c-1
        for c in 0 ..< size {
            piecesLigne.append(self[line, c].piece)
        }
        if verifierAlignement(pieces: piecesLigne) {
            return true
        }

        // Colonne
        var piecesColonne: [Piece?] = []
        // Invariant : le tableau piecesColonne contient les pièces situées aux coordonnées 0,columns à l-1, column
        for l in 0 ..< size {
            piecesColonne.append(self[l, column].piece)
        }
        if verifierAlignement(pieces: piecesColonne) {
            return true
        }

        // Diagonale
        if line == column {
            var piecesDiag1: [Piece?] = []
            // Invariant : le tableau piecesDiag1 contient les pièces situées aux coordonnées 0,0 à i-1,i-1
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
            // Invariant : le tableau piecesDiag2 contient les pièces situées aux coordonnées 0,size-1 à i-1,size-1-(i-1)
            for i in 0 ..< size {
                piecesDiag2.append(self[i, size - 1 - i].piece)
            }
            if verifierAlignement(pieces: piecesDiag2) {
                return true
            }
        }

        return false
    }

    private func verifierAlignement(pieces: [Piece?]) -> Bool {
        // Vérification de la présence de 4 pièces
        // Invariant : Quand on est au N-ieme élément, toutes les pièces précédentes ont été vérifiées et aucune n'est nil
        for piece in pieces {
            if piece == nil {
                return false
            }
        }

        var toutGrand = true
        var toutPetit = true
        var toutClair = true
        var toutSombre = true
        var toutCarre = true
        var toutRond = true
        var toutRempli = true
        var toutVide = true

        // Invariant A : Pour chaque attribut et boolean associé, le boolean est true si toutes les pièces examinées possèdent l'attribut en question
        for i in 0 ..< pieces.count {
            guard let p = pieces[i] else { return false }
            
            // Taille
            if p.estGrand == false { toutGrand = false }
            if p.estGrand == true { toutPetit = false }

            // Couleur
            if p.estClair == false { toutClair = false }
            if p.estClair == true { toutSombre = false }

            // Forme
            if p.estCarre == false { toutCarre = false }
            if p.estCarre == true { toutRond = false }  
            // Remplissage
            if p.estRempli == false { toutRempli = false }
            if p.estRempli == true { toutVide = false }
        }

        if toutGrand || toutPetit || toutClair || toutSombre || toutCarre || toutRond || toutRempli || toutVide {
            return true
        }
        
        return false
    }
}