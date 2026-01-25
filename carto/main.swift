
// tableau des pièces pour l'affichage dans le terminal
let tableauPiecesAffichage = [
    "p⚫","p🕳️","p⬛","p🔲"
    ,"p⚪","pO","p⬜","p🔳"
    ,"g⚫","g🕳️","g⬛","g🔲"
    ,"g⚪","gO","g⬜","g🔳"]


//fonction qui convertit une pièce en son index dans le tableau d'affichage
func pieceToIndex(piece: Piece) -> Int {
    var index = 0
    if piece.estGrand { index += 8 }
    if piece.estClair { index += 4 }
    if piece.estCarre { index += 2 }
    if piece.estRempli { index += 1 }
    return index
}
//fonction qui affiche le plateau dans le terminal
func afficherPlateau(plateau: Plateau) {
    print("\n   0    1    2    3")
    // Invariant : Toutes les lignes précédentes ont déjà été affichées dans la console
    for y in 0..<4 {
        var ligne = "\(y) "
        for x in 0..<4 {
            // Utilisation du subscript [x,y] défini dans la spécification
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

//initialisation des joueurs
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
    
    // affichage de la pièce en main
    if let pEnMain = jeu.joueur_actuel.piece_en_main() {
        print("\nVous devez poser : \(tableauPiecesAffichage[pieceToIndex(piece: pEnMain)])")
        print("Coordonnées (x y) :")
        // lire les coordonnées
        let entree = readLine() ?? "0 0"
        let coords = entree.split(separator: " ")
        if coords.count == 2 {
            let y = Int(coords[0]) ?? 0
            let x = Int(coords[1]) ?? 0
            // poser la pièce et 
            jeu.tour(x: x, y: y)
        }
    }
    if jeu.jeu_fini().estFini { break }
    
    //affichage des pièces restantes
    print("\nPièces disponibles en réserve :")
    let reste = jeu.pieces_restantes
    //invarient : pour tout n < i reste[n] est affiché
    for i in 0...(15-jeu.plateau.count) {
        let p = reste[i]
        print("\(i):\(tableauPiecesAffichage[pieceToIndex(piece: p)])", terminator: "  ")
        if (i + 1) % 4 == 0 { print("") }
    }
    //choisir la pièce
    print("\n\n\(jeu.joueur_actuel.nom), choisissez l'index de la pièce pour l'autre joueur")
    let indexChoisi = Int(readLine() ?? "0") ?? 0
    if indexChoisi < reste.count {
        let pChoisie = reste[indexChoisi]
        // Transfert de la pièce
        jeu.donne_piece(piece :pChoisie, donneur: jeu.joueur_actuel)
    }
}

// Récupération du résultat final
let (estFini, gagnant) = jeu.jeu_fini()
afficherPlateau(plateau: jeu.plateau)

// Affichage du résultat

print("\n--- PARTIE TERMINÉE ---")
if let vainqueur = gagnant {
    print("🏆 VICTOIRE DE \(vainqueur.nom) !")
} else {
    print("🤝 MATCH NUL : Le plateau est plein.")
}