import Foundation

public protocol PieceProtocol {
    var estGrand: Bool { get }

    var estClair: Bool { get }

    var estCarre: Bool { get }

    var estRempli: Bool { get }
}


public struct Piece: PieceProtocol, Equatable {
    public let estGrand: Bool
    public let estClair: Bool
    public let estCarre: Bool
    public let estRempli: Bool

    public init(estGrand: Bool, estClair: Bool, estCarre: Bool, estRempli: Bool) {
        self.estGrand = estGrand
        self.estClair = estClair
        self.estCarre = estCarre
        self.estRempli = estRempli
    }
}
