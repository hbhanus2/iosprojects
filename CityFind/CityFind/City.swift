//
//  City.swift
//  CityFind
//
//  Created by Harsh Bhanushali on 4/1/25.
//


import Foundation

struct City: Identifiable, Codable {
    var id = UUID()
    let geonameId: Int
    let name: String
    let countrycode: String
    let population: Int
    let lat: Double
    let lng: Double
    
    // Coding keys to map JSON keys to Swift property names
    enum CodingKeys: String, CodingKey {
        case geonameId
        case name
        case countrycode
        case population
        case lat
        case lng
    }
}