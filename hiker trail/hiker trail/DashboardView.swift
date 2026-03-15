//
//  GeoNamesViewModel.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//


import SwiftUI

struct DashboardView: View {
    @StateObject private var trailVM = TrailViewModel()

    var body: some View {
        VStack(spacing: 20) {
            NavigationLink(destination: NearbyHikesMapView(viewModel: trailVM)) {
                Text("Find Nearby Hikes")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }

            NavigationLink(destination: SavedHikesView(viewModel: trailVM)) {
                Text("Saved Hikes")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }

            NavigationLink(destination: CompletedHikesView(viewModel: trailVM)) {
                Text("Completed Hikes")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .navigationTitle("Hiking Dashboard")
    }
}
