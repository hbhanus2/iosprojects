//
//  part2.swift
//  planetjumpLab3
//
//  Created by Harsh Bhanushali on 2/11/25.
//
import SwiftUI

struct part2: View {
    let weight: Double
    @State private var showRocket = false
    @State private var shouldNavigate = false
    var body: some View {
        VStack {
            Text("On Jupiter")
                .bold()
            
            Text("Your Earth weight: \(String(format: "%.1f", weight)) kg")
            Text("Your Jupiter weight: \(String(format: "%.1f", weight * 2.4)) kg")
                .padding()
            Text("Damn,I feel heavier now!!!")
                .bold()     .foregroundStyle(.orange)
                     Image("jupiter")
                         .resizable()
                         .aspectRatio(contentMode: .fit)
                         .frame(width: 300, height: 300)
                         .padding()
            if showRocket {
                Image("rocketflying")
                    .resizable()
                    .frame(width: 600, height: 980)
                    .transition(.scale)
            }
            
            Button(action: {
                showRocket = true
              
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.1) {
                    shouldNavigate = true
                }
            }) {
                Text("Back to Moon")
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.gray)
                    .cornerRadius(10)
            }
            .navigationDestination(isPresented: $shouldNavigate) {
                part1(weight: weight)
            }
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        part2(weight: 50.0)
    }
}
