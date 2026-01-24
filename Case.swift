import Foundation

public protocol CaseProtocol {
    var piece: PieceProtocol? { get }
    var estRempliCase: Bool { get }
    mutating func attribuer(piece: PieceProtocol)
}

public struct Case: CaseProtocol {
    private var _piece: PieceProtocol?

    public init() {
        self._piece = nil
    }

    public var piece: PieceProtocol? {
        return _piece
    }

    public var estRempliCase: Bool {
        return _piece != nil
    }

    public mutating func attribuer(piece: PieceProtocol) {
        guard !estRempliCase else {
            FatalError("Case déjà remplie")
        }
        self._piece = piece
    }
}
