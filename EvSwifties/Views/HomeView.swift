import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: StationViewModel
    
    @State private var latitude: String = ""
    @State private var longitude: String = ""
    @State private var presentResults: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Enter Location Coordinates") {
                    TextField("Latitude (e.g., 34.0522)", text: $latitude)
                        .keyboardType(.decimalPad)
                    TextField("Longitude (e.g., -118.2437)", text: $longitude)
                        .keyboardType(.decimalPad)
                }
                
                Section {
                    Button(action: searchButtonTapped) {
                        if viewModel.isNearbyLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Find Stations Nearby")
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .disabled(viewModel.isNearbyLoading || latitude.isEmpty || longitude.isEmpty)
                }
                
                if let errorMessage = viewModel.nearbyErrorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Search Nearby")
            .navigationDestination(isPresented: $presentResults) {
                NearbyStationListView()
            }
        }
    }
    
    func searchButtonTapped() {
        Task {
            // Call the renamed VM function
            await viewModel.fetchStationsByCoord(latitude: latitude, longitude: longitude)
            
            if viewModel.nearbyErrorMessage == nil {
                presentResults = true
            }
        }
    }
}
