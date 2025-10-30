import SwiftUI

struct FavoritesView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "star.slash")
                    .font(.largeTitle)
                    .foregroundColor(.secondary)
                    .padding()
                Text("Your favorite stations will appear here.")
                    .font(.title3)
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
}
