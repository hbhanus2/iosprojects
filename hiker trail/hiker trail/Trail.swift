//
//  Trail.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//

// Trail.swift
import Foundation
import CoreLocation

struct Trail: Identifiable, Hashable {
    let id = UUID()
   

    // Base metadata
    let name: String
    let distance: String
    let difficulty: String
    let elevationGain: String
    let hasRestrooms: Bool
    let isPetFriendly: Bool
    let coordinate: CLLocationCoordinate2D?

    // Google metadata
    let imageURL: String?
    let starRating: Double?
    let estimatedTime: String
    let previewDescription: String

    // Yelp metadata
    let reviewCount: Int?
    let yelpUrl: String?
    let photos: [String]?
    let isGoodForKids: Bool?
    let hasBikeParking: Bool?
    let hasParkingLot: Bool?

    static func ==(lhs: Trail, rhs: Trail) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

