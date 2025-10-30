//
//  EvSwiftiesApp.swift
//  EvSwifties
//
//  Created by Charuka Muthukumarana on 10/30/25.
//

import SwiftUI

@main
struct EvSwiftiesApp: App {
    // Create a single instance of the ViewModel and inject it into the environment
    @StateObject private var stationViewModel = StationViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(stationViewModel)
        }
    }
}
