import Foundation

public protocol PlateauProtocol {
    var estVide: Bool { get }

    var count: Int { get }

    var estRempliPlateau: Bool { get }

    subscript(line: Int, column: Int) -> CaseProtocol { get }

    mutating func placer(piece: PieceProtocol, at line: Int, column: Int)

    func estGagnant(at line: Int, column: Int) -> Bool
}
