import SwiftUI

struct GameSetupView: View {

    var body: some View {

        VStack {
            Text("Game Setup")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Add players here")
                .foregroundStyle(.secondary)
        }
        
    }
}

#Preview {
    NavigationStack {
        GameSetupView()
    }
}
