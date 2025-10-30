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
                } else if viewModel.exploreStations.isEmpty {
                    // Show a message if the default search returned nothing
                    Text("No stations found in the default area.")
                        .foregroundColor(.secondary)
                        .padding()
                } else {
                    // Use the 'exploreStations' array
                    List(viewModel.exploreStations) { station in
                        NavigationLink(destination: StationDetailView(station: station)) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(station.name)
                                    .font(.headline)
                                Text(station.address)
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
                // when the view first appears.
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
