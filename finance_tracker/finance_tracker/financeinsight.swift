//
//  financeinsight.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI
import Charts


struct financeinsight: View {
    @EnvironmentObject var financeStore: FinanceStore
    // to calc latest expenses from the categories and assign color
    var latestExpenses: [ExpenseCategory] {
        guard let lastEntry = financeStore.entries.last else { return [] }
        return lastEntry.expenses.map { category, amount in
            ExpenseCategory(
                category: category,
                amount: amount,
                color: getCategoryColor(category)
            )
        }
    }
    
    var totalIncome: Double {
        financeStore.entries.reduce(0) { $0 + $1.income }
    }
    
    var totalExpenses: Double {
        financeStore.entries.reduce(0) { $0 + $1.expenses.values.reduce(0, +) }
    }
    
    var totalSavings: Double {
        financeStore.entries.reduce(0) { $0 + $1.savings }
    }

    var insightMessage: String {
        if financeStore.entries.isEmpty {
            return "You didnt add no data yet!"
        }
        
        let avgExpenses = totalExpenses / Double(financeStore.entries.count)
        let avgSavings = totalSavings / Double(financeStore.entries.count)
        let avgIncome = totalIncome / Double(financeStore.entries.count)
// to display the message depending on the financial stats
        if avgExpenses > (0.3 * avgIncome) {
            return "You are overspending!"
        } else if avgSavings >= (0.1 * avgIncome) && avgSavings <= (0.3 * avgIncome) {
            return "You have a balanced budget!"
        } else if avgSavings > (0.3 * avgIncome) {
            return "You are saving well!"
        } else {
            return "Consider adjusting your budget."
        }
    }

    var body: some View {
        VStack(spacing: 10) {
            Text("Overall Stats📈")
                .font(.title)
                .fontWeight(.bold)
                .padding()

            Text(insightMessage)
                .font(.headline)
                .foregroundColor(.blue)
                .padding()
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
            

            if !latestExpenses.isEmpty {
                VStack {
                    Text("Latest Expense Distribution")
                        .font(.headline)
                        .padding(.top)
                    
                    Chart(latestExpenses) { data in
                        SectorMark(
                            angle: .value("Expense", data.amount),
                            innerRadius: .ratio(0.4),
                            outerRadius: .inset(10)
                        )
                        .foregroundStyle(data.color)
                    }
                    .frame(height: 300)
                    .padding()

                    // Legend
                    VStack(alignment: .leading, spacing: 15) {
                        ForEach(latestExpenses) { category in
                            HStack {
                                Circle()
                                    .fill(category.color)
                                    .frame(width: 10, height: 10)
                                Text(category.category)
                                    .frame(width: 100, alignment: .leading)
                                Text("$\(category.amount, specifier: "%.2f")")
                                    .foregroundColor(.secondary)
                                Text("(\(calculatePercentage(amount: category.amount))%)")
                                    .foregroundColor(.secondary)
                                    .font(.caption)
                            }
                        }
                    }
                    .padding()
                }
            } else {
                Text("No expense data available")
                    .foregroundColor(.secondary)
                    .padding()
            }

            Spacer()
        }
        .padding()
    }
    
    private func calculatePercentage(amount: Double) -> String {
        let total = latestExpenses.reduce(0) { $0 + $1.amount }
        let percentage = (amount / total) * 100
        return String(format: "%.1f", percentage)
    }
    // color for eaach category
    private func getCategoryColor(_ category: String) -> Color {
        switch category {
        case "Food": return .blue
        case "Rent": return .red
        case "Transport": return .green
        case "Entertainment": return .orange
        case "Utilities": return .purple
        case "Misc": return .gray
        default: return .black
        }
    }
}


struct financeinsightView_Previews: PreviewProvider {
    static var previews: some View {
        financeinsight()
            .environmentObject(FinanceStore())
    }
}
