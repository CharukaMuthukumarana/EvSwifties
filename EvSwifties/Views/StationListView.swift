import SwiftUI

struct StationListView: View {
    // Get the ViewModel from the environment
    @EnvironmentObject var viewModel: StationViewModel

    var body: some View {
        NavigationStack {
            Group {
                // Use the 'explore' specific state properties
                if viewModel.isExploreLoading {
                    ProgressView("Fetching stations...")
                } else if let errorMessage = viewModel.exploreErrorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                        .padding()
                } else {
                    // Use the 'exploreStations' array
                    List(viewModel.exploreStations) { station in
                        NavigationLink(destination: StationDetailView(station: station)) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(station.name)
                                    .font(.headline)
                                Text(station.city)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Explore Stations")
            .task {
                // Call the 'fetchExploreStations' function
                if viewModel.exploreStations.isEmpty {
                    await viewModel.fetchExploreStations()
                }
            }
        }
    }
}

#Preview {
    let previewVM = StationViewModel()
    return StationListView().environmentObject(previewVM)
}
