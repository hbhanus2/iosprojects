//
//  Park.swift
//  FindtheNature
//
//  Created by Harsh Bhanushali on 3/18/25.
//


import Foundation
import SwiftData
import MapKit

@Model
class Park {
    var name: String
    var location: String
    var parkDescription: String 
    var latitude: Double
    var longitude: Double
    var imageName: String

    // Computed property for coordinates
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(name: String, location: String, parkDescription: String, latitude: Double, longitude: Double, imageName: String) {
        self.name = name
        self.location = location
        self.parkDescription = parkDescription // Use the renamed property here
        self.latitude = latitude
        self.longitude = longitude
        self.imageName = imageName
    }
}

