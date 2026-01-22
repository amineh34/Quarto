import Foundation

public protocol CaseProtocol {
    var piece: PieceProtocol? { get }
    var estRempliCase: Bool { get }
    mutating func attribuer(piece: PieceProtocol)
}
