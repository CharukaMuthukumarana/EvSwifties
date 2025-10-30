import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            // Tab 1: The new Home/Search page
            HomeView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            
            // Tab 2: The original list of stations
            StationListView()
                .tabItem {
                    Label("Explore", systemImage: "map.fill")
                }
            
            // Tab 3: List of favorite stations
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(StationViewModel())
}
