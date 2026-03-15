//
//  ElevationViewModel.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/20/25.
//


import Foundation
import CoreLocation

@MainActor
class ElevationViewModel: ObservableObject {
    @Published var elevation: String = "Loading..."

    func fetchElevation(for coordinate: CLLocationCoordinate2D) async {
        let username = "hbhanus2"
        let urlString = "http://api.geonames.org/srtm3JSON?lat=\(coordinate.latitude)&lng=\(coordinate.longitude)&username=\(username)"

        guard let url = URL(string: urlString) else {
            self.elevation = "Error: Invalid URL"
            return
        }

        do {
            print("Elevation API URL:", url)

            let (data, _) = try await URLSession.shared.data(from: url)
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let elevationValue = json["srtm3"] as? Int {
                self.elevation = "\(elevationValue) m"
            } else {
                self.elevation = "Unavailable"
            }
        } catch {
            self.elevation = "Error fetching elevation"
            print("Elevation fetch error: \(error)")
        }
    }
}
