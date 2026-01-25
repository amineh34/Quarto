import Foundation

public protocol PieceProtocol {
    // vrai si la pièce est grande, faux si petite.
    var estGrand: Bool { get }

    // vrai si la pièce est claire, faux si sombre.
    var estClair: Bool { get }

    // vrai si la pièce est carrée, faux si ronde.
    var estCarre: Bool { get }

    // vrai si la pièce est pleine, faux si creuse.
    var estRempli: Bool { get }
}

public struct Piece: PieceProtocol, Equatable {
    public let estGrand: Bool
    public let estClair: Bool
    public let estCarre: Bool
    public let estRempli: Bool

    // init: Bool x Bool x Bool x Bool -> Piece
    // Initialise une pièce.
    // - Parameters:
    //   - estGrand: Taille de la pièce.
    //   - estClair: Couleur de la pièce.
    //   - estCarre: Forme de la pièce.
    //   - estRempli: Remplissage de la pièce.
    public init(estGrand: Bool, estClair: Bool, estCarre: Bool, estRempli: Bool) {
        self.estGrand = estGrand
        self.estClair = estClair
        self.estCarre = estCarre
        self.estRempli = estRempli
    }
}
