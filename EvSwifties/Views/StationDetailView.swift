import SwiftUI

struct StationDetailView: View {
    // This view receives a single station to display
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
                }
                .padding(.vertical, 4)
            }
            
            Section("Available Connectors") {
                // Loop over the unique connector types
                ForEach(station.connectorTypes, id: \.self) { connectorType in
                    Text(connectorType)
                }
            }
        }
        .navigationTitle(station.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    // You'll need to create a mock Station for the preview to work
    // This is just a basic structure; fill with mock data as needed.
    let mockStation = Station(
        id: 1,
        addressInfo: AddressInfo(
            title: "Example Station",
            addressLine1: "123 Main St",
            town: "Anytown",
            stateOrProvince: "CA",
            postcode: "12345"
        ),
        connections: [
            Connection(connectionType: ConnectionType(title: "Type 2 (Socket)")),
            Connection(connectionType: ConnectionType(title: "CHAdeMO"))
        ]
    )
    
    return NavigationStack {
        StationDetailView(station: mockStation)
    }
}
