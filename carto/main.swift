let tableauPiecesAffichage = ["p⚫","p🕳️","p⬛","p🔲","p⚪","pO","p⬜","p🔳","g⚫","g🕳️","g⬛","g🔲","g⚪","gO","g⬜","g🔳"]

func pieceToIndex(piece: Piece) -> Int {
    var index = 0
    if piece.estGrand { index += 8 }
    if piece.estClair { index += 4 }
    if piece.estCarre { index += 2 }
    if piece.estRempli { index += 1 }
    return index
}

func afficherPlateau(plateau: Plateau) {
    print("\n   0    1    2    3")
    // Invariant : Toutes les lignes précédentes ont déjà été affichées dans la console
    for y in 0..<4 {
        var ligne = "\(y) "
        for x in 0..<4 {
            // Utilisation du subscript [x,y] défini dans ta spécification
            let caseActuelle = plateau[x, y]
            if let piece = caseActuelle.piece {
                let idx = pieceToIndex(piece: piece)
                ligne += tableauPiecesAffichage[idx] + "  "
            } else {
                ligne += " .   "
            }
        }
        print(ligne)
    }
}


var j1 = Joueur()
var j2 = Joueur()

print("Nom du Joueur 1 :")
j1.nom = readLine() ?? "J1"
print("Nom du Joueur 2 :")
j2.nom = readLine() ?? "J2"

// On récupère les pièces initialisées par le plateau comme tu l'as spécifié
var jeu = Jeu(joueur1: j1, joueur2: j2)

print("\nBienvenue. La partie commence !")


// Condition : On boucle tant que le jeu n'est pas fini (victoire ou plateau rempli)
while !jeu.jeu_fini().estFini {
    
    print("TOUR DE : \(jeu.joueur_actuel.nom)")
    afficherPlateau(plateau: jeu.plateau)
    
    // Pose de la pièce (si le joueur en a une en main)
    if let pEnMain = jeu.joueur_actuel.piece_en_main() {
        print("\nVous devez poser : \(tableauPiecesAffichage[pieceToIndex(piece: pEnMain)])")
        print("Coordonnées (x y) :")
        
        let entree = readLine() ?? "0 0"
        let coords = entree.split(separator: " ")
        if coords.count == 2 {
            let y = Int(coords[0]) ?? 0
            let x = Int(coords[1]) ?? 0
            jeu.tour(x: x, y: y, piece: pEnMain)
        }
    }
    if jeu.jeu_fini().estFini { break }
    
    // Choix de la pièce pour l'adversaire
    print("\nPièces disponibles en réserve :")
    let reste = jeu.pieces_restantes
    for i in 0...(15-jeu.plateau.count) {
        let p = reste[i]
        print("\(i):\(tableauPiecesAffichage[pieceToIndex(piece: p)])", terminator: "  ")
        if (i + 1) % 4 == 0 { print("") }
    }

    print("\n\n\(jeu.joueur_actuel.nom), choisissez l'index de la pièce pour l'autre joueur")
    let indexChoisi = Int(readLine() ?? "0") ?? 0
    if indexChoisi < reste.count {
        let pChoisie = reste[indexChoisi]
        // Transfert de la pièce
        jeu.donne_piece(piece :pChoisie, donneur: jeu.joueur_actuel)
    }
}


let (estFini, gagnant) = jeu.jeu_fini()
afficherPlateau(plateau: jeu.plateau)

print("\n--- PARTIE TERMINÉE ---")
if let vainqueur = gagnant {
    print("🏆 VICTOIRE DE \(vainqueur.nom) !")
} else {
    print("🤝 MATCH NUL : Le plateau est plein.")
}