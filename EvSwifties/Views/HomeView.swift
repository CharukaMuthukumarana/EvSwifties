//
//  HomeView.swift
//  Ev Swifties
//
//  Created by Charuka Muthukumarana on 10/30/25.
//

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
                        // Show a loading spinner inside the button if loading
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
                
                // Show an error message if one exists
                if let errorMessage = viewModel.nearbyErrorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Search Nearby")
            .navigationDestination(isPresented: $presentResults) {
                // This is the destination view shown after a successful search
                NearbyStationListView()
            }
        }
    }
    
    func searchButtonTapped() {
        Task {
            // Call the new VM function
            await viewModel.fetchStations(latitude: latitude, longitude: longitude)
            
            // If the search was successful (no error), present the results view
            if viewModel.nearbyErrorMessage == nil  {
                presentResults = true
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(StationViewModel())
}
