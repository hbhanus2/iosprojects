//
//  ContentView.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var financeStore = FinanceStore()
    var body: some View {
        //nav stack for the options
        NavigationStack {
            VStack(spacing: 20) {
                Text("Personal Finance Tracker")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding()
                Text("Welcome!!!") .fontWeight(.bold)
                Spacer()
                NavigationLink(destination: financialdata()) {
                    Text("Enter Financial Data")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                
                NavigationLink(destination: financetrack()) {
                    Text("View My Finances")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                
                NavigationLink(destination: financeinsight()) {
                    Text("How Am I Doing?")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                
                Spacer()
            }
            .padding()
        }
        // to set up environment with the FinanceStore so that all the child classes can access it too
        .environmentObject(financeStore)
    }
}


struct ContentView_: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
