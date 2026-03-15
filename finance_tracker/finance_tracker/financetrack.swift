//
//  financetrack.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//
import SwiftUI

struct financetrack: View {
    @EnvironmentObject var financeStore: FinanceStore
    //to calc total expenses,income and savings using all the entries
    var totalExpenses: Double {
        financeStore.entries.reduce(0) { $0 + $1.expenses.values.reduce(0, +) }
    }
    
    var totalIncome: Double {
        financeStore.entries.reduce(0) { $0 + $1.income }
    }
    
    var totalSavings: Double {
        financeStore.entries.reduce(0) { $0 + $1.savings }
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("View My Finances")
                .font(.title)
                .fontWeight(.bold)
                .padding()
            
            if financeStore.entries.isEmpty {
                Text("No financial data available yet")
                    .foregroundColor(.secondary)
                    .padding()
            } else {
                List(financeStore.entries) { entry in
                    HStack {
                        Text(formatDate(entry.date))
                            .fontWeight(.bold)
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("Income: $\(entry.income, specifier: "%.2f")")
                                .foregroundColor(.gray)
                            Text("Expenses: $\(entry.expenses.values.reduce(0, +), specifier: "%.2f")")
                                .foregroundColor(.black)
                            Text("Savings: $\(entry.savings, specifier: "%.2f")")
                                .foregroundColor(.gray)
                        }
                    }
                }
                
                VStack(spacing: 10) {
                    Text("Summary")
                        .font(.headline)
                        .padding(.top)
                    
                    HStack(spacing: 20) {
                        VStack {
                            Text("Total Income")
                                .font(.subheadline)
                            Text("$\(totalIncome, specifier: "%.2f")")
                                .foregroundColor(.gray)
                        }
                        
                        VStack {
                            Text("Total Expenses")
                                .font(.subheadline)
                            Text("$\(totalExpenses, specifier: "%.2f")")
                                .foregroundColor(.black)
                        }
                        
                        VStack {
                            Text("Total Savings")
                                .font(.subheadline)
                            Text("$\(totalSavings, specifier: "%.2f")")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
            }
            
            Spacer()
        }
        .padding()
    }
    //to get just date from the system to store with entry
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

struct financetrackView_Previews: PreviewProvider {
    static var previews: some View {
        financetrack()
            .environmentObject(FinanceStore()) 
    }
}
