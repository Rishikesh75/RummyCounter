import Foundation

struct Game: Identifiable, Codable {
    let id: UUID
    var name: String
    var players: [Player]
    var dateCreated: Date
    var isCompleted: Bool

    init(name: String, players: [Player]) {
        self.id = UUID()
        self.name = name.isEmpty ? "Rummy Game" : name
        self.players = players
        self.dateCreated = Date()
        self.isCompleted = false
    }
}
