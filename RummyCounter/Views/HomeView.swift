import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameViewModel: GameViewModel

    var body: some View {

        NavigationStack {

            VStack(spacing: 0) {

                Spacer()

                // MARK: - App Logo
                Image(systemName: "suit.club.fill")
                    .font(.system(size: 70))
                    .foregroundStyle(.green)

                // MARK: - Title
                Text("Rummy Counter")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 16)

                Text("Keep score effortlessly")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 4)

                Spacer()

                // MARK: - New Game Button
                NavigationLink(destination: GameSetupView()) {

                    HStack {

                        Image(systemName: "plus.circle.fill")

                        Text("New Game")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.horizontal)

                // MARK: - Resume Game Card
                if let activeGame = gameViewModel.activeGame {
                    NavigationLink(destination: ActiveGameView()) {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "play.circle.fill")
                                    .foregroundColor(.green)
                                Text("Resume Game")
                                    .font(.headline)
                                Spacer()
                                Text("Active")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.green)
                                    .clipShape(Capsule())
                            }
                            
                            Divider()
                            
                            Text(activeGame.name)
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            Text(activeGame.players.map { $0.name }.joined(separator: ", "))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                            
                            HStack {
                                Spacer()
                                Text("Continue Playing")
                                    .fontWeight(.semibold)
                                    .foregroundColor(.green)
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.green)
                                Spacer()
                            }
                            .padding(.top, 8)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.thinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .buttonStyle(.plain)
                    .padding()
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "clock.arrow.circlepath")
                                .foregroundColor(.gray)
                            Text("Resume Game")
                                .font(.headline)
                                .foregroundColor(.gray)
                        }
                        
                        Divider()
                        
                        Text("No Active Game")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        HStack {
                            Spacer()
                            Text("No game in progress")
                                .fontWeight(.semibold)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        .padding(.top, 8)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
//                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .opacity(0.6)
                    .padding()
                }

                Spacer()

                Divider()

                
                VStack(spacing: 6) {

                    Text("Rummy Counter")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Text("Version 1.0")
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
                .padding(.bottom, 20)

            }
//            .navigationBarHidden(true)
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(GameViewModel())
}
