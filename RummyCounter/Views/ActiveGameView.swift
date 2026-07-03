import SwiftUI

struct ActiveGameView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showEndGameAlert = false

    var body: some View {
        VStack(spacing: 0) {
            if let game = gameViewModel.activeGame {
                ScrollView {
                    VStack(spacing: 20) {
                        // Game Header Card
                        VStack(spacing: 8) {
                            Text(game.name)
                                .font(.title2)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                            
                            Text("Started on \(game.dateCreated.formatted(date: .abbreviated, time: .shortened))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(16)
                        .padding(.horizontal)
                        .padding(.top)

                        // Scoreboard Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Scoreboard")
                                .font(.headline)
                                .foregroundColor(.secondary)
                                .padding(.horizontal)

                            ForEach(game.players) { player in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(player.name)
                                            .font(.headline)
                                        Text("Current Score")
                                              .font(.caption)
                                              .foregroundColor(.secondary)
                                    }

                                    Spacer()

                                    Text("\(player.totalScore)")
                                        .font(.system(size: 28, weight: .bold, design: .rounded))
                                        .foregroundColor(player.totalScore >= 100 ? .red : .green)
                                }
                                .padding()
//                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                                .padding(.horizontal)
                            }
                        }
                    }
                }

                // End Game Button
                VStack {
                    Button(role: .destructive, action: {
                        showEndGameAlert = true
                    }) {
                        Text("End Game")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(14)
                    }
                    .padding()
                }
//                .background(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: -4)
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "gamecontroller.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.gray.opacity(0.4))
                    Text("No Active Game")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Button("Go Back") {
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
                .frame(maxHeight: .infinity)
            }
        }
        .navigationTitle("Active Game")
//        .navigationBarTitleDisplayMode(.inline)
        .alert("End Game?", isPresented: $showEndGameAlert) {
            Button("Cancel", role: .cancel) { }
            Button("End & Clear", role: .destructive) {
                gameViewModel.endActiveGame()
                dismiss()
            }
        } message: {
            Text("Are you sure you want to end this game? All current scores will be cleared.")
        }
    }
}

#Preview {
    NavigationStack {
        ActiveGameView()
            .environmentObject(GameViewModel())
    }
}
