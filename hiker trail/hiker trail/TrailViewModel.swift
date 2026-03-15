//
//  SavedTrailDetailView.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//

import CoreLocation
import Foundation
import MapKit

class TrailViewModel: ObservableObject {
    @Published var savedHikes: [Trail] = []
    @Published var completedHikes: [Trail] = []

    func saveHike(_ trail: Trail) {
        let difficulties = ["1", "2", "3"]
        let randomizedDifficulty = difficulties.randomElement() ?? "Moderate"

        let randomizedTrail = Trail(
            name: trail.name,
            distance: trail.distance,
            difficulty: randomizedDifficulty,
            elevationGain: trail.elevationGain,
            hasRestrooms: trail.hasRestrooms,
            isPetFriendly: trail.isPetFriendly,
            coordinate: trail.coordinate,
            imageURL: trail.imageURL,
            starRating: trail.starRating,
            estimatedTime: trail.estimatedTime,
            previewDescription: trail.previewDescription,
            reviewCount: trail.reviewCount,
            yelpUrl: trail.yelpUrl,
            photos: trail.photos,
            isGoodForKids: trail.isGoodForKids,
            hasBikeParking: trail.hasBikeParking,
            hasParkingLot: trail.hasParkingLot
        )

        savedHikes.append(randomizedTrail)
    }
    func markHikeCompleted(_ trail: Trail) {
        if let index = savedHikes.firstIndex(where: { $0.id == trail.id }) {
            savedHikes.remove(at: index)
            completedHikes.append(trail)
        }
    }
}
