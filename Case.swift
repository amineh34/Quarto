import Foundation

public protocol CaseProtocol {
    // La pièce dans la case, ou nil si vide.
    var piece: PieceProtocol? { get }

    // vrai s'il y a une pièce sur la Case.
    var estRempliCase: Bool { get }

    // Attribue une pièce à la case.
    // Précondition : !estRempliCase
    // Postcondition : estRempliCase devient vrai
    // - Parameter piece: La pièce à placer.
    mutating func attribuer(piece: PieceProtocol)
}

public struct Case: CaseProtocol {
    // Stockage de pièce
    private var piece: PieceProtocol?

    // init: -> Case
    // Crée une case vide.
    // Postcond: init().estRempliCase == false
    public init() {
        self.piece = nil
    }

    // contient: Case -> Pièce?
    public var piece: PieceProtocol? {
        return piece
    }

    // estRemplicase: Case -> bool
    public var estRempliCase: Bool {
        return piece != nil
    }

    // attribuer: Case x Piece -> Case
    // Precond: !estRempliCase()
    public mutating func attribuer(piece: PieceProtocol) {
        guard !estRempliCase else {
            FatalError("Case déjà remplie")
        }
        self.piece = piece
    }
}
