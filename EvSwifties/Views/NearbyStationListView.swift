import SwiftUI

struct NearbyStationListView: View {
    @EnvironmentObject var viewModel: StationViewModel

    var body: some View {
        
        if viewModel.nearbyStations.isEmpty {
            // Show the "empty" view
            VStack(spacing: 10) {
                Image(systemName: "map.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.secondary)
                
                Text("No Stations Found")
                    .font(.title2.bold())
                
                Text("No stations were found within that search distance. Try a different location.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .navigationTitle("Nearby Stations")
            .navigationBarTitleDisplayMode(.inline)
        } else {
            // Show the list of results
            List(viewModel.nearbyStations) { station in
                NavigationLink(destination: StationDetailView(station: station)) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(station.name)
                            .font(.headline)
                        Text(station.address)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Nearby Stations")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
