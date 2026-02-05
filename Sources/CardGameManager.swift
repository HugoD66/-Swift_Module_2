// TP2 - Card Game System
// Card Game Manager with Singleton Pattern

import Foundation

final class CardGameManager {
    static let shared: CardGameManager = CardGameManager()

    private init() {}

    func run() {
        print("Card Game: War")
        print("=================\n")

        let player1 = HumanPlayer(name: "Alice")
        let player2 = AIPlayer(name: "Bob")

        let game = Game(player1: player1, player2: player2)
        game.play()

////// Test during development: ///////

        //Part 1:
        /* print("== Rank test ==")
        for rank in Rank.allCases {
            print(rank.name)
        }

        print("\n== Suit test ==")
        for suit in Suit.allCases {
            print(suit.symbol)
        }*/


        //Part 2 :
        /*print("\n== Card test ==")
        let card1 = Card(rank: .ace, suit: .spades)
        let card2 = Card(rank: .king, suit: .hearts)

        print(card1.description)
        print(card2.description)
        print("card1 > card2 ? \(card1 > card2)")*/

        //Part 3 :
        /*let deck = Deck()
        print("Deck size after init: \(deck.cards.count)")

        let firstDraw = deck.draw()
        print("First draw: \(firstDraw?.description ?? "nil")")
        print("Deck size after draw: \(deck.cards.count)")

        deck.initializeDeck()
        print("Deck size after reset: \(deck.cards.count)")*/

        //Part 6 :
        /*
        let player1 = HumanPlayer(name: "Hugo")
        let player2 = AIPlayer(name: "Bob AI")

        let game = Game(player1: player1, player2: player2)
        game.play()
        */

        //Part 7 :
        /*let cards: [Card] = [
            Card(rank: .five, suit: .hearts),
            Card(rank: .ace, suit: .spades),
            Card(rank: .king, suit: .diamonds)
        ]
        print(cards.description)
        print(cards.highest()?.description ?? "nil")
        */
    }
}
