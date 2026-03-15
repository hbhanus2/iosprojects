//
//  YelpBusinessDetail.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/20/25.
//


struct YelpCoord: Codable {
    let latitude: Double
    let longitude: Double
}

// YelpCategory
struct YelpCate: Codable {
    let alias: String
    let title: String
}

// YelpAttributes
struct YelpAttributes: Codable {
    let goodForKids: Bool?
    let dogsAllowed: Bool?
    let bikeParking: Bool?
    let lotParking: Bool?

    enum CodingKeys: String, CodingKey {
        case goodForKids = "GoodForKids"
        case dogsAllowed = "DogsAllowed"
        case bikeParking = "BikeParking"
        case lotParking = "LotParking"
    }
}

// YelpBusinessDetail
struct YelpBusinessDetail: Codable {
    let id: String
    let name: String
    let rating: Double?
    let review_count: Int?
    let image_url: String?
    let url: String?
    let photos: [String]?
    let coordinates: YelpCoord
    let categories: [YelpCate]
    let attributes: YelpAttributes?
}
