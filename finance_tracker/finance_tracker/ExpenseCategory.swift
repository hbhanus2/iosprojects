//
//  ExpenseCategory.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI

struct ExpenseCategory: Identifiable {
    let id = UUID()
    let category: String
    let amount: Double
    let color: Color
}
