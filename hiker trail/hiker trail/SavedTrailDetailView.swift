//
//  SavedTrailDetailView.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/19/25.
//

import CoreLocation
import SwiftUI
import MapKit

struct SavedTrailDetailView: View {
    let trail: Trail
    @ObservedObject var viewModel: TrailViewModel
    @StateObject var elevationVM = ElevationViewModel()
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let imageURL = trail.imageURL, let url = URL(string: imageURL) {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(height: 200)
                                .clipped()
                        case .failure:
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 200)
                        @unknown default:
                            EmptyView()
                        }
                    }
                }
                

                VStack(alignment: .leading, spacing: 10) {
                    Text(trail.name).font(.largeTitle).bold()

                    Text("🚶🏻‍♂️‍➡️Distance: \(trail.distance)")
                    Text("📶 Elevation: \(elevationVM.elevation)")
                    Text("📈Difficulty: \(trail.difficulty)")
                    Text("🕰️ Estimated Time: \(trail.estimatedTime)")

                    if let rating = trail.starRating {
                        Text("⭐️ Rating: \(String(format: "%.1f", rating)) / 5")
                    }

                

                    if !trail.previewDescription.isEmpty {
                        Divider()
                        Text("About this trail:")
                            .font(.headline)
                        Text(trail.previewDescription)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }

                    Divider()
                    Text("Features")
                        .font(.headline)

                    VStack(alignment: .leading, spacing: 6) {
                        if trail.isPetFriendly {
                            Label("Pet Friendly", systemImage: "🦮")
                        }
                        if trail.hasRestrooms {
                            Label("Restrooms Available", systemImage: "🚽")
                        }
                        if trail.hasParkingLot == true {
                            Label("Parking Lot", systemImage: "🅿️")
                        }
                        if trail.hasBikeParking == true {
                            Label("Bike Parking", systemImage: "🚲")
                        }
                        if trail.isGoodForKids == true {
                            Label("Good for Kids", systemImage: "👶")
                        }
                    }
                }

                Button("Mark as Completed") {
                    viewModel.markHikeCompleted(trail)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle("Trail Info")
        .task {
                    if let coord = trail.coordinate {
                        await elevationVM.fetchElevation(for: coord)
                    }
                }
    }
}
