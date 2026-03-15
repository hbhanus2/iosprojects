//
//  ContentView.swift
//  BMIcalculator
//
//  Created by Harsh Bhanushali on 1/28/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View{
        VStack{
            Text("Welcome to the BMI calculator app")
        }
        NavigationStack{
            NavigationLink("Part 1"){
                part1()
            }.buttonStyle(.borderedProminent)
            NavigationLink("Part 2"){
                part2()
            }.buttonStyle(.borderedProminent)
            

        }
    }
}
#Preview {
    ContentView()
}
