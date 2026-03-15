//
//  city.swift
//  CityFinder
//
//  Created by Harsh Bhanushali on 4/1/25.
//

import Foundation
//response from the geonameApi
struct CityResponse: Codable {
    let geonames: [City]
}
//city details
struct City: Codable, Identifiable {
    let id: Int
    let name: String
    let countryCode: String
    let population: Int
    let latitude: Double
    let longitude: Double
    // to map JSON keys
    enum CodingKeys: String, CodingKey {
        case id = "geonameId"
        case name
        case countryCode = "countrycode"
        case population
        case latitude = "lat"
        case longitude = "lng"
    }
}
