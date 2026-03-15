//
//  CityFinderApp.swift
//  CityFinder
//
//  Created by Harsh Bhanushali on 4/1/25.
//

import SwiftUI
import SwiftData

@main
struct CityFinderApp: App {
    // to initialize ModelContainer for data persistence
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
