import Foundation

// Renamed from EvResponse to Station for clarity in our app
// This struct matches the api-ninjas JSON response
struct Station: Decodable, Identifiable {
    var id: UUID { UUID() }
    
    let is_active: Bool
    let name: String
    let address: String
    let city: String?
    let region: String?
    let country: String?
    let latitude: Double
    let longitude: Double
    let connections: [StationConnection]
}

// Renamed to StationConnection to avoid a name conflict with SwiftUI's Connection
struct StationConnection: Decodable {
    let type_name: String?
    let type_official: String?
    let level: Int?
    let num_connectors: Int?
}
