//
//  ContentView.swift
//  planetjumpLab3
//
//  Created by Harsh Bhanushali on 2/11/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var weight: String = ""
    @State private var showRocket = false
       @State private var shouldNavigate = false
        
    var body: some View {
        NavigationStack {
            VStack {
                Text("Welcome to Planet Weight App")
                    .bold()
                
                Text("You are on Earth 🌏")
                    .bold()
                
                HStack {
                                   Text("Enter Weight :")
                                   TextField("Weight", text: $weight)
                                       .textFieldStyle(RoundedBorderTextFieldStyle())
                                       .frame(width: 100)
                                       .keyboardType(.decimalPad)
                               }
                               .padding()
                Image("earth")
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
                                   DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                                       shouldNavigate = true
                                   }
                               }) {
                                   Text("Let's Go to Moon")
                                       .foregroundColor(.white)
                                       .padding()
                                       .background(Color.gray)
                                       .cornerRadius(10)
                               }
                 //used navdestination because navlink wasnt working with this idea,i still faced the some issue because it was supposed to be a gif to make it seem cooler but it work out
                               .navigationDestination(isPresented: $shouldNavigate) {
                                   part1(weight: Double(weight) ?? 0.0)
                               }
                           }
                           .padding()
            

        }

    }
}

#Preview {
    ContentView()
}
