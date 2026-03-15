//
//  ParkDetailView.swift
//  FindtheNature
//
//  Created by Harsh Bhanushali on 3/18/25.
//


import SwiftUI
import MapKit

struct ParkDetailView: View {
    let park: Park

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(park.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                Text(park.name)
                    .font(.largeTitle)
                    .bold()

                Text(park.location)
                    .font(.headline)
                    .foregroundColor(.gray)

                // Updated Map implementation using MapContentBuilder
                Map(position: .constant(.region(
                    MKCoordinateRegion(
                        center: park.coordinate,
                        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
                    )
                ))) {
                    Annotation(park.name, coordinate: park.coordinate) {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundColor(.red)
                            .font(.title)
                    }
                }
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 10))

                Text(park.parkDescription)
                    .font(.body)
                    .padding()
            }
            .padding()
            .navigationTitle("Park Details")
        }
    }
}
