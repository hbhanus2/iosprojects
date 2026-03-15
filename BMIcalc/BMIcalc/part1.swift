//
//  part1.swift
//  BMIcalc
//
//  Created by Harsh Bhanushali on 1/28/25.
//

import SwiftUI

struct part1: View {
        @State private var height: Int = 60
        @State private var weight: Int = 150
        @State private var bmi: Int?
        @State private var idealWeight: Int?

        var body: some View {
            VStack {
                Text(" Ideal Weight Calculator")
                    .font(.title)
                    .bold()

                Spacer().frame(height: 20)

                HStack {
                    Text("Height (in inches):")
                    TextField("Enter Height", value: $height, formatter: NumberFormatter())
                        
                }
                .padding()

                HStack {
                    Text("Weight (in pounds):")
                    TextField("Enter Weight", value: $weight, formatter: NumberFormatter())
                        
                }
                .padding()

                Button("Calculate") {
                    calculateBMI()
                }
                .buttonStyle(.borderedProminent)
                .padding()

                if let bmi = bmi, let idealWeight = idealWeight {
                    Text("Your BMI: \(bmi)") .foregroundColor(getMessageColor())
                    Text("Ideal Weight: \(idealWeight) lbs").foregroundColor(getMessageColor())
                }
            }
            .padding()
        }

        func calculateBMI() {
            
            bmi = (weight * 703) / (height * height)
            idealWeight = (5*21) + ((height - 60) * (21/5))
            //took ideal bmi for a male which was 21 i didnt know if i had to take the gender as well as prof didnt ask for it 

        }
    func getMessageColor() -> Color {
        let difference = weight - idealWeight!
        
        if difference > 20 { return .red }
        if difference > 10 { return .blue }
        if difference > 5 { return .purple }
        if difference >= -5 { return .green }
        return .yellow
    }

    }
//various functions used to make it easier for me and to use it repeatedly
#Preview {
    part1()
}

