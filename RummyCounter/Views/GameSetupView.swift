import SwiftUI

struct GameSetupView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var gameName: String = ""
    @State private var newPlayerName: String = ""
    @State private var players: [Player] = []
    @State private var isGameActive: Bool = false
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 24) {
                    GameDetailsSection(gameName: $gameName)
                        .padding(.horizontal)
                        .padding(.top, 16)
                    
                    AddPlayerSection(
                        newPlayerName: $newPlayerName,
                        addPlayer: addPlayer
                    )
                    .padding(.horizontal)
                    
                    PlayersListSection(
                        players: players,
                        removeAt: removePlayer(at:)
                    )
                    .padding(.horizontal)
                }
            }
            
            BottomActionBar(
                playersCount: players.count,
                startGame: startGame
            )
        }
        .navigationTitle("Game Setup")
//        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $isGameActive) {
            ActiveGameView()
        }
    }
    
    private func addPlayer() {
        let trimmedName = newPlayerName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }
        
        // Prevent adding duplicate names case-insensitively
        if !players.contains(where: { $0.name.lowercased() == trimmedName.lowercased() }) {
            let newPlayer = Player(name: trimmedName)
            players.append(newPlayer)
        }
        
        newPlayerName = ""
    }
    
    private func removePlayer(at index: Int) {
        players.remove(at: index)
    }
    
    private func startGame() {
        let finalName = gameName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? "Game \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short))"
            : gameName
        gameViewModel.startGame(name: finalName, players: players)
        isGameActive = true
    }
}

// MARK: - Subviews

private struct GameDetailsSection: View {
    @Binding var gameName: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Game Details")
                .font(.headline)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)
            
            HStack {
                Image(systemName: "pencil")
                    .foregroundColor(.green)
                TextField("Enter game name (e.g. Club Rummy)", text: $gameName)
                    .textFieldStyle(.plain)
            }
            .padding()
            .cornerRadius(12)
        }
    }
}

private struct AddPlayerSection: View {
    @Binding var newPlayerName: String
    var addPlayer: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Players")
                .font(.headline)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)
            
            HStack(spacing: 12) {
                HStack {
                    Image(systemName: "person.badge.plus")
                        .foregroundColor(.green)
                    TextField("Player Name", text: $newPlayerName)
                        .textFieldStyle(.plain)
                        .submitLabel(.done)
                        .onSubmit {
                            addPlayer()
                        }
                }
                .padding()
                .cornerRadius(12)
                
                Button(action: addPlayer) {
                    Image(systemName: "plus")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 50, height: 50)
                        .background(isAddDisabled ? Color.green.opacity(0.5) : Color.green)
                        .clipShape(Circle())
                }
                .disabled(isAddDisabled)
            }
        }
    }
    
    private var isAddDisabled: Bool {
        newPlayerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

private struct PlayersListSection: View {
    let players: [Player]
    var removeAt: (Int) -> Void
    
    var body: some View {
        Group {
            if players.isEmpty {
                EmptyPlayersView()
            } else {
                PlayersListView(players: players, removeAt: removeAt)
            }
        }
    }
}

private struct EmptyPlayersView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.3.sequence.fill")
                .font(.system(size: 48))
                .foregroundColor(.gray.opacity(0.4))
                .padding(.top, 20)
            
            Text("No players added yet")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Text("Add at least 2 players to start")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}

private struct PlayersListView: View {
    let players: [Player]
    var removeAt: (Int) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Player List (\(players.count))")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.horizontal, 4)
            
            ForEach(Array(players.enumerated()), id: \.element.id) { index, player in
                PlayerRow(
                    index: index,
                    playerName: player.name,
                    onDelete: { removeAt(index) }
                )
            }
        }
    }
}

private struct PlayerRow: View {
    let index: Int
    let playerName: String
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            Text("\(index + 1)")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 24, height: 24)
                .background(Color.green)
                .clipShape(Circle())
            
            Text(playerName)
                .font(.body)
                .fontWeight(.medium)
            
            Spacer()
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
                    .padding(8)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
//        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

private struct BottomActionBar: View {
    let playersCount: Int
    var startGame: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            if playersCount < 2 {
                Text("Add \(2 - playersCount) more player\(playersCount == 1 ? "" : "s") to start")
                    .font(.caption)
                    .foregroundColor(.orange)
                    .fontWeight(.medium)
            }
            
            Button(action: startGame) {
                Text("Start Game")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(playersCount >= 2 ? Color.green : Color.gray.opacity(0.3))
                    .cornerRadius(14)
            }
            .disabled(playersCount < 2)
        }
        .padding()
//        .background(Color(.systemBackground))
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: -4)
    }
}

#Preview {
    NavigationStack {
        GameSetupView()
            .environmentObject(GameViewModel())
    }
}
