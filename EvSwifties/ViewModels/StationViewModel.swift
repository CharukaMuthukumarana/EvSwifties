import Foundation
import Combine

class StationViewModel: ObservableObject {
    
    // --- State for Nearby Search ---
    @Published var nearbyStations: [Station] = []
    @Published var isNearbyLoading: Bool = false
    @Published var nearbyErrorMessage: String?
    
    // --- State for Explore Tab ---
    @Published var exploreStations: [Station] = []
    @Published var isExploreLoading: Bool = false
    @Published var exploreErrorMessage: String?
    
    private let apiKey = "3d89038d-2953-4dc4-8312-0be5412dcc03"
    private let apiURL = "https://api.openchargemap.io/v3/poi/"

    /// Fetches stations based on a specific latitude and longitude
    func fetchStations(latitude: String, longitude: String) async {
        // Basic validation
        guard let lat = Double(latitude), let lon = Double(longitude) else {
            nearbyErrorMessage = "Invalid coordinates. Please enter valid numbers."
            return
        }
        
        // Build the URL with parameters for lat/long search
        // Fetches 50 results within a 20-mile radius
        let urlString = "\(apiURL)?output=json&latitude=\(lat)&longitude=\(lon)&distance=20&distanceunit=Miles&maxresults=50&key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            nearbyErrorMessage = "Invalid URL"
            return
        }
        
        isNearbyLoading = true
        nearbyErrorMessage = nil
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Clear old results before decoding new ones
            self.nearbyStations = []
            
            let decoder = JSONDecoder()
            self.nearbyStations = try decoder.decode([Station].self, from: data)
            
            self.isNearbyLoading = false

            
        } catch {
            self.isNearbyLoading = false
            self.nearbyErrorMessage = "Failed to fetch data: \(error.localizedDescription)"
            print(error)
        }
    }

    /// Fetches a default list of stations for the Explore tab
    func fetchExploreStations() async {
        // Build the URL for the default "Explore" list (e.g., 50 results from the US)
        let urlString = "\(apiURL)?output=json&countrycode=US&maxresults=50&key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            exploreErrorMessage = "Invalid URL"
            return
        }
        
        isExploreLoading = true
        exploreErrorMessage = nil
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decoder = JSONDecoder()
            self.exploreStations = try decoder.decode([Station].self, from: data)
            
            self.isExploreLoading = false
            
        } catch {
            self.isExploreLoading = false
            self.exploreErrorMessage = "Failed to fetch data: \(error.localizedDescription)"
            print(error)
        }
    }
}
