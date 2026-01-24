import Foundation

public protocol PlateauProtocol {
    var estVide: Bool { get }

    var count: Int { get }

    var estRempliPlateau: Bool { get }

    subscript(line: Int, column: Int) -> CaseProtocol { get }

    mutating func placer(piece: PieceProtocol, at line: Int, column: Int)

    func estGagnant(at line: Int, column: Int) -> Bool
}


public struct Plateau: PlateauProtocol {
    private var cases: [Case]

    private let size = 4

    public init() {
        self.cases = Array(repeating: Case(), count: size * size)
    }

    public var estVide: Bool {
        return count == 0
    }

    public var count: Int {
        return cases.filter { $0.estRempliCase }.count
    }

    public var estRempliPlateau: Bool {
        return count == 16
    }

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

        func verifierSequence(_ coords: [(Int, Int)]) -> Bool {
            let pieces = coords.map { self[$0.0, $0.1].piece }

            guard pieces.allSatisfy({ $0 != nil }) else { return false }

            let piecesDecomposees = pieces.compactMap { $0 }
            guard piecesDecomposees.count == 4 else { return false }

            let tousGrand = piecesDecomposees.allSatisfy { $0.estGrand }
            let tousPetit = piecesDecomposees.allSatisfy { !$0.estGrand } // Tous non grand -> Tous petit

            let tousClair = piecesDecomposees.allSatisfy { $0.estClair }
            let tousSombre = piecesDecomposees.allSatisfy { !$0.estClair }

            let tousCarre = piecesDecomposees.allSatisfy { $0.estCarre }
            let tousRond = piecesDecomposees.allSatisfy { !$0.estCarre }

            let tousRempli = piecesDecomposees.allSatisfy { $0.estRempli }
            let tousVide = piecesDecomposees.allSatisfy { !$0.estRempli }

            return tousGrand || tousPetit || tousClair || tousSombre || tousCarre || tousRond || tousRempli || tousVide
        }

        let coordsLigne = (0..<size).map { (line, $0) }
        if verifierSequence(coordsLigne) { return true }

        let coordsColonne = (0..<size).map { ($0, column) }
        if verifierSequence(coordsColonne) { return true }

        if line == column {
            let coordsDiag1 = (0..<size).map { ($0, $0) }
            if verifierSequence(coordsDiag1) { return true }
        }

        if line + column == size - 1 {
            let coordsDiag2 = (0..<size).map { ($0, size - 1 - $0) }
            if verifierSequence(coordsDiag2) { return true }
        }

        return false
    }
}
