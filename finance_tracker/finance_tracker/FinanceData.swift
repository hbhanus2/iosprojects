//
//  FinanceData.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI
// format of each entry
struct FinanceEntry: Identifiable, Codable {
    var id = UUID()// unique id for each entry
    let date: Date
    let income: Double
    let expenses: [String: Double]
    let savings: Double
}

class FinanceStore: ObservableObject {
    @Published var entries: [FinanceEntry] = []
    // to load the saved data and decode it
    init() {
        loadData()
    }
    
    func addEntry(income: Double, expenses: [String: Double], savings: Double) {
        let newEntry = FinanceEntry(
            date: Date(),
            income: income,
            expenses: expenses,
            savings: savings
        )
        entries.append(newEntry)
        //save data to user and encode it 
        saveData()
    }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: "SavedFinanceData")
        }
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: "SavedFinanceData"),
           let decoded = try? JSONDecoder().decode([FinanceEntry].self, from: data) {
            entries = decoded
        }
    }
}
