import Foundation
import Combine

class StationViewModel: ObservableObject {
    
    // --- IMPORTANT ---
    // PASTE YOUR API KEY FROM api-ninjas.com HERE
    private let apiKey = "ZF05BLphH817v/IqZ7pf8Q==gU7IPPyx8JBsMEUk"
    
    private let evApiURL = "https://api.api-ninjas.com/v1/evcharger"
    // We no longer need the cityApiURL

    // State for Nearby Search
    @Published var nearbyStations: [Station] = []
    @Published var isNearbyLoading: Bool = false
    @Published var nearbyErrorMessage: String?
    
    // State for Explore Tab
    @Published var exploreStations: [Station] = []
    @Published var isExploreLoading: Bool = false
    @Published var exploreErrorMessage: String?
    
    /// Fetches stations based on a specific latitude and longitude (FOR SEARCH TAB)
    func fetchStationsByCoord(latitude: String, longitude: String) async {
        guard !apiKey.isEmpty && apiKey != "YOUR_API_KEY_HERE" else {
            nearbyErrorMessage = "Please enter your API Key in StationViewModel.swift"
            return
        }
        
        guard let lat = Double(latitude), let lon = Double(longitude) else {
            nearbyErrorMessage = "Invalid coordinates."
            return
        }
        
        let urlString = "\(evApiURL)?lat=\(lat)&lon=\(lon)&distance=10"
        
        guard let url = URL(string: urlString) else {
            nearbyErrorMessage = "Invalid URL"
            return
        }
        
        isNearbyLoading = true
        nearbyErrorMessage = nil
        
        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "X-Api-Key")
        
        let data: Data
        do {
            (data, _) = try await URLSession.shared.data(for: request)
        } catch {
            nearbyErrorMessage = "Network request failed: \(error.localizedDescription)"
            isNearbyLoading = false
            return
        }

        do {
            self.nearbyStations = []
            let decoder = JSONDecoder()
            self.nearbyStations = try decoder.decode([Station].self, from: data)
        } catch {
            self.nearbyErrorMessage = "Failed to parse API response. See console for details."
            print("--- DECODING ERROR (Nearby Search) ---")
            print("Failed to decode JSON. Error: \(error)")
            if let responseString = String(data: data, encoding: .utf8) {
                print("Raw API Response: \(responseString)")
            }
        }
        
        isNearbyLoading = false
    }

    func fetchExploreStations() async {
        guard !apiKey.isEmpty && apiKey != "YOUR_API_KEY_HERE" else {
            exploreErrorMessage = "Please enter your API Key in StationViewModel.swift"
            return
        }
        
        isExploreLoading = true
        exploreErrorMessage = nil
        
        // We will fetch stations from a hard-coded central location
        let lat = 6.9072091
        let lon = 79.8727407
        let distance = 50 // 50km is the max allowed by the API
        
        let urlString = "\(evApiURL)?lat=\(lat)&lon=\(lon)&distance=\(distance)"
        
        guard let url = URL(string: urlString) else {
            exploreErrorMessage = "Invalid URL"
            return
        }

        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "X-Api-Key")
        
        let data: Data
        do {
            (data, _) = try await URLSession.shared.data(for: request)
        } catch {
            exploreErrorMessage = "Network request failed: \(error.localizedDescription)"
            isExploreLoading = false
            return
        }

        do {
            self.exploreStations = []
            let decoder = JSONDecoder()
            self.exploreStations = try decoder.decode([Station].self, from: data)
        } catch {
            self.exploreErrorMessage = "Failed to parse API response. See console for details."
            print("--- DECODING ERROR (Explore) ---")
            print("Failed to decode JSON. Error: \(error)")
            if let responseString = String(data: data, encoding: .utf8) {
                print("Raw API Response: \(responseString)")
            }
        }

        isExploreLoading = false
    }

}

// Helper to allow throwing string errors
extension String: Error {}
