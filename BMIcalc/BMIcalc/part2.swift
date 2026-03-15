//
//  part2.swift
//  BMIcalc
//
//  Created by Harsh Bhanushali on 1/28/25.
//

import SwiftUI

struct part2: View {
    @State private var height: Int = 60
      @State private var weight: Int = 150
      @State private var bmi: Int = 0
      @State private var idealWeight: Int = 0
      @State private var message: String = ""

      var body: some View {
          VStack {
              Text("BMI & Ideal Weight Calculator")
                  .font(.title)
                  .bold()

              Spacer().frame(height: 20)

              VStack {
                  Text("Weight: \(weight) lbs")
                  Slider(value: Binding(
                      get: { Double(weight) },
                      set: { weight = Int($0) }
                  ), in: 50...300, step: 1)
                  .onChange(of: weight) { _ in calculateBMI() }
              }
              .padding()

              VStack {
                  Text("Height: \(height) inches")
                  Slider(value: Binding(
                      get: { Double(height) },
                      set: { height = Int($0) }
                  ), in: 50...90, step: 1)
                  .onChange(of: height) { _ in calculateBMI() }
              }
              .padding()

              Text("Your BMI: \(bmi)")
              Text("Ideal Weight: \(idealWeight) lbs")
                  .padding()

              Text(message)
                  .foregroundColor(getMessageColor())
                  .bold()
          }
          .padding()
          .onAppear { calculateBMI() }
      }

      func calculateBMI() {
          bmi = (weight * 703) / (height * height)
                  idealWeight = (5*21) + ((height - 60) * (21/5))
                  updateMessage()      }

      func updateMessage() {
          let difference = weight - idealWeight
          if difference > 20 { message = "You are overweight" }
          else if difference > 10 { message = "You need to control your weight" }
          else if difference > 5 { message = "Watch your weight gain" }
          else if difference > -5 { message = "You are in good shape" }
          else { message = "Eat more carbs" }
      }

      func getMessageColor() -> Color {
          let difference = weight - idealWeight
          if difference > 20 { return .red }
          if difference > 10 { return .blue }
          if difference > 5 { return .purple }
          if difference > -5 { return .green }
          return .yellow
      }
  }

#Preview {
    part2()
}
