//
//  finance_trackerApp.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI
import SwiftData

@main
struct financetrackerApp: App {
    @StateObject private var financeStore = FinanceStore()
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
                .environmentObject(financeStore)
        }
        .modelContainer(sharedModelContainer)
    }
}
