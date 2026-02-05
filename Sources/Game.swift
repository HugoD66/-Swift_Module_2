import Foundation

final class Game {
    let player1: Player
    let player2: Player
    let deck: Deck

    init(player1: Player, player2: Player, deck: Deck = Deck()) {
        self.player1 = player1
        self.player2 = player2
        self.deck = deck
    }

    func dealCards() {
        while let card = deck.draw() {
            if player1.hand.count <= player2.hand.count {
                player1.receiveCard(card)
            } else {
                player2.receiveCard(card)
            }
        }
    }

    func playRound() {
        guard let card1 = player1.playCard(), let card2 = player2.playCard() else {
            return
        }

        print("\(player1.name) plays \(card1.description)")
        print("\(player2.name) plays \(card2.description)")

        if card1 > card2 {
            player1.score += 1
            print("-> \(player1.name) wins the round\n")
        } else if card1 < card2 {
            player2.score += 1
            print("-> \(player2.name) wins the round\n")
        } else {
            resolveWar()
        }
    }

    func play() {
        deck.shuffle()
        dealCards()

        print("Dealing done.")
        print("\(player1.name): \(player1.hand.count) cards")
        print("\(player2.name): \(player2.hand.count) cards\n")

        while !player1.hand.isEmpty && !player2.hand.isEmpty {
            playRound()
        }

        print("Game Over, final score:")
        print("\(player1.name): \(player1.score)")
        print("\(player2.name): \(player2.score)")

        if player1.score > player2.score {
            print("👑 Winner: \(player1.name)")
        } else if player2.score > player1.score {
            print("👑 Winner: \(player2.name)")
        } else {
            print("👑 It's a tie! Both are winners! 👑")
        }
    }

    private func burnCards(for player: Player, count: Int) -> Bool {
        if player.hand.count < count {
            return false
        }

        player.hand.removeFirst(count)
        return true
    }

    private func resolveWar() {
        print("WAR! ( Egalités de cartes )\n")

        while true {
            let player1CanBurn = burnCards(for: player1, count: 3)
            let player2CanBurn = burnCards(for: player2, count: 3)

            if !player1CanBurn && !player2CanBurn {
                print("Both players cannot continue the war.\n")
                return
            } else if !player1CanBurn {
                player2.score += 1
                print("\(player1.name) cannot continue the war -> \(player2.name) wins the war\n")
                return
            } else if !player2CanBurn {
                player1.score += 1
                print("\(player2.name) cannot continue the war -> \(player1.name) wins the war\n")
                return
            }

            guard let warCard1 = player1.playCard(), let warCard2 = player2.playCard() else {
                return
            }

            print("\(player1.name) war card: \(warCard1.description)")
            print("\(player2.name) war card: \(warCard2.description)")

            if warCard1 > warCard2 {
                player1.score += 1
                print("-> \(player1.name) wins the war\n")
                return
            } else if warCard2 > warCard1 {
                player2.score += 1
                print("-> \(player2.name) wins the war\n")
                return
            } else {
                print("-> War again!\n")
            }
        }
    }
}
