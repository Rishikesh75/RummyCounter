import SwiftUI

@main
struct RummyCounterApp: App {
    @StateObject private var gameViewModel = GameViewModel()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(gameViewModel)
        }
    }
}
