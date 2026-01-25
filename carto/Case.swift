import Foundation

public protocol CaseProtocol {
    // La pièce dans la case, ou nil si vide.
    var piece: Piece? { get }

    // vrai s'il y a une pièce sur la Case.
    var estRempliCase: Bool { get }

    // Attribue une pièce à la case.
    // Précondition : !estRempliCase
    // Postcondition : estRempliCase devient vrai
    // - Parameter piece: La pièce à placer.
    mutating func attribuer(piece: Piece)
}

public struct Case: CaseProtocol {
    // Stockage de pièce
    private var piece_stocke: Piece?

    // init: -> Case
    // Crée une case vide.
    // Postcond: init().estRempliCase == false
    public init() {
        self.piece_stocke = nil
    }

    // contient: Case -> Pièce?
    public var piece: Piece? {
        return piece_stocke
    }

    // estRemplicase: Case -> bool
    public var estRempliCase: Bool {
        return piece_stocke != nil
    }

    // attribuer: Case x Piece -> Case
    // Precond: !estRempliCase()
    public mutating func attribuer(piece: Piece) {
        self.piece_stocke = piece
    }
}
