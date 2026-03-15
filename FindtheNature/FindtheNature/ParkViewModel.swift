//
//  Item.swift
//  FindtheNature
//
//  Created by Harsh Bhanushali on 3/18/25.
//

import Foundation
import MapKit

class ParkViewModel: ObservableObject {
    @Published var searchResults: [Park] = []
    @Published var favoriteParks: [Park] = []
    
    private let sampleParks = [
        Park(name: "Golden Gate Park", location: "San Francisco, CA",
             parkDescription: "A large urban park with gardens, lakes, and trails.",
             latitude: 37.7694, longitude: -122.4862,
             imageName: "golden_gate"),
        Park(name: "Yosemite National Park", location: "California, USA",
             parkDescription: "Famous for its waterfalls, cliffs, and giant sequoia trees.",
             latitude: 37.8651, longitude: -119.5383,
             imageName: "yosemite"),
        Park(name: "Grand Canyon", location: "Arizona, USA",
             parkDescription: "A breathtaking canyon carved by the Colorado River.",
             latitude: 36.1069, longitude: -112.1129,
             imageName: "grand_canyon")
    ]


    
    init() {
        searchResults = sampleParks
    }
    
    func searchParks(query: String, region: MKCoordinateRegion) {
        if query.isEmpty {
            searchResults = sampleParks
        } else {
            searchResults = sampleParks.filter { $0.name.localizedCaseInsensitiveContains(query) }
        }
        print("Search Results: \(searchResults.map { $0.name })") // Debugging
    }


    
    func addParkToFavorites(_ park: Park) {
        if !favoriteParks.contains(park) {
            favoriteParks.append(park)
        }
    }
    
    func deletePark(at offsets: IndexSet) {
        favoriteParks.remove(atOffsets: offsets)
    }
    
   


}
