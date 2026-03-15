//
//  part1.swift
//  planetjumpLab3
//
//  Created by Harsh Bhanushali on 2/11/25.
//

import SwiftUI

struct part1: View {
    let weight: Double
    @State private var showRocket = false
    @State private var shouldNavigateToEarth = false
    @State private var shouldNavigateToJupiter = false
    var body: some View {
        VStack {
            Text("On Moon 🌕")
                .bold()
            
            Text("Your Earth weight: \(String(format: "%.1f", weight)) kg")
            Text("Your Moon weight: \(String(format: "%.1f", weight/6)) kg")
                .padding()
            Text("I feel lighter!!!")
                .bold()     .foregroundStyle(.gray)
            Image("moon")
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
                        
            HStack(spacing: 20) {
                           Button(action: {
                               showRocket = true
                            
                               DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                                   shouldNavigateToEarth = true
                               }
                           }) {
                               Text("Back to Earth")
                                   .foregroundColor(.white)
                                   .padding()
                                   .background(Color.blue)
                                   .cornerRadius(10)
                           }
                           //just for fun added extra time to reach jupiter
                           Button(action: {
                               showRocket = true
                           
                               DispatchQueue.main.asyncAfter(deadline: .now() + 2.1) {
                                   shouldNavigateToJupiter = true
                               }
                           }) {
                               Text("Go to Jupiter")
                                   .foregroundColor(.white)
                                   .padding()
                                   .background(Color.orange)
                                   .cornerRadius(10)
                           }
                       }
                       //used navdestination because navlink wasnt working with this idea i still faced the some issue because it was supposed to be a gif to make it seem cooler but it work out
                       .navigationDestination(isPresented: $shouldNavigateToEarth) {
                           ContentView()
                       }
                       
                       .navigationDestination(isPresented: $shouldNavigateToJupiter) {
                           part2(weight: weight)
                       }
                   }
                   .padding()
    }
}

#Preview {
    NavigationStack {
        part1(weight: 50.0)
    }
}
