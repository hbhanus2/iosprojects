//
//  Untitled.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI
struct financialdata: View {
    @EnvironmentObject var financeStore: FinanceStore
    @State private var income: String = ""
    @State private var savings: String = ""
    @State private var categoryExpenses: [String: String] = [
           "Food": "",
           "Rent": "",
           "Transport": "",
           "Entertainment": "",
           "Utilities": "",
           "Misc": ""
       ]
      // array for the categories
      let expenseCategories = ["Food", "Rent", "Transport", "Entertainment", "Utilities", "Misc"]
    //to calc total expenses adding from the categories
    var totalExpenses: Double {
            categoryExpenses.values.compactMap { Double($0) }.reduce(0, +)
        }

      
    var body: some View {
        VStack(spacing: 10) {
            Text("Enter Your Today's Hustle Stats 🔥")
                .fontWeight(.bold)
                .padding()
            Text("Enter Total Income 💵") 
            TextField("Enter Income", text: $income)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.decimalPad)
                .padding()
            
            Text("Enter Expenses by Category 🍱🏠🚗🎭🛠️")
                            ForEach(expenseCategories, id: \.self) { category in
                            HStack {
                                Text(category)
                                    .frame(width: 100, alignment: .leading)
                                
                                TextField("Amount", text: Binding(
                                    get: { categoryExpenses[category] ?? "" },
                                    set: { categoryExpenses[category] = $0 }
                                ))
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.decimalPad)
                            }
                            .padding(.horizontal)
                        }
                        
                        
            Text("Enter Total Savings 📈")
            TextField("Enter Savings", text: $savings)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.decimalPad)
                .padding()
            
            Text("Total Expenses: $\(totalExpenses, specifier: "%.2f")")
                          .font(.headline)
                          .foregroundColor(.red)
                          .padding()

                      Button(action: {
                          saveData()
                      }) {
                          Text("Save Data")
                              .frame(maxWidth: .infinity)
                              .padding()
                              .background(Color.black)
                              .foregroundColor(.white)
                              .cornerRadius(20)
                      }
                      .padding()
                      
                      Spacer()
                  }
                  .padding()
              }
        //convert the input entries to double and save it
    private func saveData() {
            let incomeValue = Double(income) ?? 0
            let savingsValue = Double(savings) ?? 0
            let expenses = Dictionary(uniqueKeysWithValues: categoryExpenses.map { key, value in
                (key, Double(value) ?? 0)
            })
            // to add every new entry to financeStore obj
            financeStore.addEntry(
                income: incomeValue,
                expenses: expenses,
                savings: savingsValue
            )
            
      // to clear the form
            income = ""
            savings = ""
            categoryExpenses = categoryExpenses.mapValues { _ in "" }
        }
    }

          struct financialdataView_: PreviewProvider {
              static var previews: some View {
                  financialdata()
              }
          }
