import Foundation
import Combine

class GameViewModel: ObservableObject {
    @Published var activeGame: Game? {
        didSet {
            saveActiveGame()
        }
    }

    private let activeGameKey = "RummyCounter.ActiveGame"

    init() {
        loadActiveGame()
    }

    /// Starts a new game session.
    func startGame(name: String, players: [Player]) {
        let newGame = Game(name: name, players: players)
        self.activeGame = newGame
    }

    /// Ends the current active game.
    func endActiveGame() {
        self.activeGame = nil
    }

    /// Saves the active game state to UserDefaults.
    func saveActiveGame() {
        if let game = activeGame {
            do {
                let data = try JSONEncoder().encode(game)
                UserDefaults.standard.set(data, forKey: activeGameKey)
            } catch {
                print("Error encoding active game: \(error.localizedDescription)")
            }
        } else {
            UserDefaults.standard.removeObject(forKey: activeGameKey)
        }
    }

    /// Loads the active game from UserDefaults if one exists.
    func loadActiveGame() {
        guard let data = UserDefaults.standard.data(forKey: activeGameKey) else {
            return
        }
        do {
            let game = try JSONDecoder().decode(Game.self, from: data)
            self.activeGame = game
        } catch {
            print("Error decoding active game: \(error.localizedDescription)")
        }
    }
}
