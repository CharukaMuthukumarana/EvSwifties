//
//  NearbyStationListView.swift
//  Ev Swifties
//
//  Created by Charuka Muthukumarana on 10/30/25.
//

import SwiftUI

struct NearbyStationListView: View {
    // Get the ViewModel from the environment
    @EnvironmentObject var viewModel: StationViewModel

    var body: some View {
        // We can just show the list directly, since the loading/error
        // was handled on the previous screen (HomeView).
        
        if viewModel.nearbyStations.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "map.circle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.secondary)
                        
                        Text("No Stations Found")
                            .font(.title2.bold())
                        
                        Text("Try searching with a different location or increasing the search radius in the code.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .navigationTitle("Nearby Stations")
                    .navigationBarTitleDisplayMode(.inline)
                } else {
                    // This is the original code for showing the list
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

#Preview {
    let previewVM = StationViewModel()
    // You could manually add dummy stations to 'nearbyStations' for preview
    return NavigationStack {
        NearbyStationListView()
            .environmentObject(previewVM)
    }
}
