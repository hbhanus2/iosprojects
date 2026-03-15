//
//  citymodel.swift
//  CityFinder
//
//  Created by Harsh Bhanushali on 4/1/25.
//

import Foundation

@MainActor
class CityViewModel: ObservableObject {
    @Published var cities: [City] = []
    @Published var errorMessage: String?

    private let username = "hbhanus2"
    //to fetch cities and optionally filter by query
    func fetchCities(query:String) async {
    
        let urlString = "api.geonames.org/citiesJSON&maxRows=10&lang=en&username=\(username)"
        guard !query.isEmpty else {
            errorMessage = "Please enter a city name."
            return
        }

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL."
            return
        }
        
        do {
            //to fetch api data
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedResponse = try JSONDecoder().decode(CityResponse.self, from: data)
            cities = decodedResponse.geonames
        } catch {
            errorMessage = "Failed to fetch cities: \(error.localizedDescription)"
            print("Network error: \(error)")
        }
    }
}
