//
//  CityMapView.swift
//  CityFinder
//
//  Created by Harsh Bhanushali on 4/1/25.
//


import SwiftUI
import MapKit

struct CityMapView: View {
    let city: City
    
    @State private var position: MapCameraPosition
    //to initialize with city data
    init(city: City) {
        self.city = city
        self._position = State(initialValue: .region(MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: city.latitude, longitude: city.longitude),
            span: MKCoordinateSpan(latitudeDelta: 5.0, longitudeDelta: 5.0)
        )))
    }
    
    var body: some View {
        // for Map view to display city location 
        Map(position: $position) {
            Marker(city.name, coordinate: CLLocationCoordinate2D(latitude: city.latitude, longitude: city.longitude))
        }
        .navigationTitle(city.name)
        .edgesIgnoringSafeArea(.all)
    }
}
