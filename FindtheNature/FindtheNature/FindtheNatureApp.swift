//
//  FindtheNatureApp.swift
//  FindtheNature
//
//  Created by Harsh Bhanushali on 3/18/25.
//

import SwiftUI
import SwiftData

@main
struct FindtheNatureApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Park.self 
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

