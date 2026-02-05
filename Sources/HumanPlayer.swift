import Foundation

final class HumanPlayer: Player {
    let name: String
    var hand: [Card]
    var score: Int

    init(name: String) {
        self.name = name
        self.hand = []
        self.score = 0
    }

    func playCard() -> Card? {
        if hand.isEmpty {
            return nil
        }

        return hand.removeFirst()
    }

    func receiveCard(_ card: Card) {
        hand.append(card)
    }
}
