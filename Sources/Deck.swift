import Foundation

final class Deck {
    var cards: [Card]

    init() {
        self.cards = []
        self.initializeDeck()
    }

    func shuffle() {
        cards.shuffle()
    }

    func draw() -> Card? {
        return cards.isEmpty ? nil : cards.removeFirst() //Carte du dessus
    }

    func initializeDeck() {
        var newCards: [Card] = []

        for suit in Suit.allCases {
            for rank in Rank.allCases {
                newCards.append(Card(rank: rank, suit: suit))
            }
        }

        self.cards = newCards
        self.shuffle()
    }
}
