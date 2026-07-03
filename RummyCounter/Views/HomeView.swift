import SwiftUI

struct HomeView: View {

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
                NavigationLink(destination: ActiveGameView()) {
                    VStack(alignment: .leading, spacing: 12) {

                        HStack {
                            Image(systemName: "clock.arrow.circlepath")
                            Text("Resume Game")
                                .font(.headline)
                        }

                        Divider()

                        Text("No Active Game")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        HStack {
                            Spacer()

                            Text("View Active Games")
                                .fontWeight(.semibold)

                            Image(systemName: "chevron.right")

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
}
