//
//  SavedHikesEnhancedView.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//

import SwiftUI

struct SavedHikesView: View {
    @ObservedObject var viewModel: TrailViewModel

    var body: some View {
        List(viewModel.savedHikes) { trail in
            NavigationLink(destination: SavedTrailDetailView(trail: trail, viewModel: viewModel)) {
                HStack(spacing: 12) {
                    if let imageURL = trail.imageURL, let url = URL(string: imageURL) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipped()
                                    .cornerRadius(8)
                            case .failure:
                                Image(systemName: "photo")
                                    .resizable()
                                    .frame(width: 60, height: 60)
                            @unknown default:
                                EmptyView()
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text(trail.name).font(.headline)
                        Text("Distance: \(trail.distance)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        if !trail.elevationGain.isEmpty {
                            Text("Elevation: \(trail.elevationGain)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(.vertical, 8)
            }
        }
        .navigationTitle("Saved Hikes")
    }
}


