//
//  YelpTrailService.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/20/25.
//


import Foundation
import CoreLocation
class YelpTrailService {
        static func fetchTrails(near coordinate: CLLocationCoordinate2D) async -> [Trail] {
            let apiKey = "RK9lm1h5gl-dTxiZNgiUpAmXGVJ4aktAPA68lXDMNsCjZDI3Jed_Xa6i_g3izNkh-VDPbq5a7a4ywp-EZFKurukC-kBnT0yPAmQTD5TtHBtd_vioQxpQNrpVYaUFaHYx"
            let urlString = "https://api.yelp.com/v3/businesses/search?term=hiking&latitude=\(coordinate.latitude)&longitude=\(coordinate.longitude)&limit=10"

            guard let url = URL(string: urlString) else { return [] }

            var request = URLRequest(url: url)
            request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")

            do {
                let (data, _) = try await URLSession.shared.data(for: request)
                let response = try JSONDecoder().decode(YelpSearchResponse.self, from: data)
                let trails: [Trail] = response.businesses.map { biz in
                    Trail(
                        name: biz.name,
                        distance: "",
                        difficulty: "",
                        elevationGain: "",
                        hasRestrooms: false,
                        isPetFriendly: biz.categories.contains { $0.alias == "dog_parks" },
                        coordinate: CLLocationCoordinate2D(latitude: biz.coordinates.latitude, longitude: biz.coordinates.longitude),
                        imageURL: biz.image_url,
                        starRating: biz.rating,
                        estimatedTime: "",
                        previewDescription: biz.location.display_address.joined(separator: ", "),
                        reviewCount: biz.review_count,
                        yelpUrl: biz.url,
                        photos: nil,
                        isGoodForKids: nil,
                        hasBikeParking: nil,
                        hasParkingLot: nil
                    )
                }
                return trails
            } catch {
                print("Yelp fetch error: \(error)")
                return []
            }
        }
    }

    struct YelpSearchResponse: Decodable {
        let businesses: [YelpBusiness]
    }

    struct YelpBusiness: Decodable {
        let name: String
        let coordinates: YelpCoordinates
        let image_url: String?
        let rating: Double?
        let review_count: Int?
        let url: String?
        let location: YelpLocation
        let categories: [YelpCategory]
    }

    struct YelpCoordinates: Decodable {
        let latitude: Double
        let longitude: Double
    }

    struct YelpLocation: Decodable {
        let display_address: [String]
    }

    struct YelpCategory: Decodable {
        let alias: String
        let title: String
    }
