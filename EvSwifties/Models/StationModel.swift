//
//  StationModel.swift
//  Ev Swifties
//
//  Created by Jaindu Gajanayake on 2025-10-30.
//
import Foundation

// The main struct for a single charging station
// Conforms to Codable for JSON decoding and Identifiable for SwiftUI Lists
struct Station: Codable, Identifiable {
    let id: Int
    let addressInfo: AddressInfo
    let connections: [Connection]? // An array of connector types

    // Computed properties for easy access in our views
    var name: String {
        addressInfo.title
    }
    
    var address: String {
        // Safely unwrap optional address fields
        [addressInfo.addressLine1, addressInfo.town, addressInfo.stateOrProvince]
            .compactMap { $0 } // Remove any nil values
            .filter { !$0.isEmpty } // Remove any empty strings
            .joined(separator: ", ") // Join with commas
    }
    
    var city: String {
        addressInfo.town ?? "Unknown City"
    }

    // A computed property to get a clean, unique list of connector names
    var connectorTypes: [String] {
        guard let connections = connections else { return ["N/A"] }
        
        // Use compactMap to safely get the title from each connection
        let types = connections.compactMap { $0.connectionType?.title }
        
        // Use a Set to get only unique connector types, then sort them
        return Array(Set(types)).sorted()
    }

    // Maps the JSON keys (e.g., "ID") to our Swift properties (e.g., "id")
    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case addressInfo = "AddressInfo"
        case connections = "Connections"
    }
}

// Nested struct for address information
struct AddressInfo: Codable {
    let title: String
    let addressLine1: String?
    let town: String?
    let stateOrProvince: String?
    let postcode: String?

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case addressLine1 = "AddressLine1"
        case town = "Town"
        case stateOrProvince = "StateOrProvince"
        case postcode = "Postcode"
    }
}

// Nested struct for connection (connector) details
struct Connection: Codable {
    let connectionType: ConnectionType?

    enum CodingKeys: String, CodingKey {
        case connectionType = "ConnectionType"
    }
}

// Nested struct for the connector type's name
struct ConnectionType: Codable {
    let title: String

    enum CodingKeys: String, CodingKey {
        case title = "Title"
    }
}
