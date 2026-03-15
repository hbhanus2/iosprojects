//
//  CompletedHikesView.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//
import CoreLocation
import SwiftUI

struct CompletedHikesView: View {
    @ObservedObject var viewModel: TrailViewModel

    var body: some View {
        List(viewModel.completedHikes) { trail in
            VStack(alignment: .leading) {
                Text(trail.name).font(.headline)
                Text("Distance: \(trail.distance)").font(.subheadline).foregroundColor(.gray)
                Text("Difficulty: \(trail.difficulty)").font(.caption).foregroundColor(.secondary)
            }
        }
        .navigationTitle("Completed Hikes")
    }
}
