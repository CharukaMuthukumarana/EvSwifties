import SwiftUI

struct StationDetailView: View {
    let station: Station

    var body: some View {
        Form {
            Section("Location Details") {
                VStack(alignment: .leading, spacing: 8) {
                    Text(station.name)
                        .font(.title2.bold())
                    
                    Text(station.address)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    if let city = station.city, let region = station.region {
                        Text("\(city), \(region)")
                            .font(.subheadline)
                    }
                }
                .padding(.vertical, 4)
                
                // Show coordinates
                Text("Lat: \(station.latitude)")
                Text("Lon: \(station.longitude)")
                
                // Show status
                HStack {
                    Text("Status")
                    Spacer()
                    Text(station.is_active ? "Active" : "Inactive")
                        .foregroundColor(station.is_active ? .green : .red)
                }
            }
            
            Section("Available Connectors") {
                if station.connections.isEmpty {
                    Text("No connector information available.")
                }
                
                ForEach(station.connections, id: \.type_name) { conn in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(conn.type_name ?? "Unknown Type")
                            .font(.headline)
                        
                        if let level = conn.level {
                            Text("Level \(level) Charging")
                                .font(.subheadline)
                        }
                        
                        if let num = conn.num_connectors {
                            Text("\(num) connector(s)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle(station.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let mockStation = Station(
        is_active: true,
        name: "Example Station",
        address: "123 Main St",
        city: "Anytown",
        region: "CA",
        country: "US",
        latitude: 34.05,
        longitude: -118.24,
        connections: [
            StationConnection(type_name: "Type 1 (J1772)", type_official: "SAE J1772", level: 2, num_connectors: 2)
        ]
    )
    
    return NavigationStack {
        StationDetailView(station: mockStation)
    }
}
