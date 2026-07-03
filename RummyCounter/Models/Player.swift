import Foundation

struct Player: Identifiable, Codable {
    let id: UUID
    var name: String
    var totalScore: Int

    init(name: String) {
        self.id = UUID()
        self.name = name
        self.totalScore = 0
    }
}
