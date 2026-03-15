//
//  NearbyHikesMapView.swift
//  hiker trail
//
//  Created by Harsh Bhanushali on 4/18/25.
//
import SwiftUI
import CoreLocation
import MapKit

struct Coordinate: Equatable {
    let latitude: Double
    let longitude: Double
}

class LocationDelegate: NSObject, CLLocationManagerDelegate, ObservableObject {
    @Published var userLocation: Coordinate?
   
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let loc = locations.last {
            userLocation = Coordinate(latitude: loc.coordinate.latitude, longitude: loc.coordinate.longitude)
        }
    }
}

struct NearbyHikesMapView: View {
    @ObservedObject var viewModel: TrailViewModel
    @StateObject private var locationDelegate = LocationDelegate()
    @State private var locationManager = CLLocationManager()
    @State private var hasCenteredMap = false

    @State private var position: MapCameraPosition = .automatic
    @State private var selectedTrail: Trail?
    @State private var yelpTrails: [Trail] = []
    @StateObject var elevationVM = ElevationViewModel()
    @State private var route: MKRoute?
    @State private var routeStart: CLLocationCoordinate2D?
    @State private var routeEnd: CLLocationCoordinate2D?

    var body: some View {
        ZStack {
            Map(position: $position, selection: $selectedTrail) {
                ForEach(yelpTrails) { trail in
                    if let coordinate = trail.coordinate {
                        Marker(trail.name, coordinate: coordinate)  .tag(trail)
                    }
                }

                if let route = route {
                    MapPolyline(route.polyline)
                        .stroke(Color.purple, style: StrokeStyle(lineWidth: 4, dash: [10]))

                    if let start = routeStart {
                        Annotation("Start", coordinate: start) {
                            Image(systemName: "figure.walk")
                                .foregroundColor(.green)
                        }
                    }

                    if let end = routeEnd {
                        Annotation("End", coordinate: end) {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.red)
                        }
                    }
                }
            }
            .mapControls {
                MapCompass()
                MapUserLocationButton()
            }
            .mapStyle(.standard(elevation: .realistic))
            .onAppear {
                locationManager.delegate = locationDelegate
                locationManager.requestWhenInUseAuthorization()
                locationManager.startUpdatingLocation()
            }
            .onChange(of: selectedTrail) {
                if let coord = selectedTrail?.coordinate {
                    Task {
                        await elevationVM.fetchElevation(for: coord)
                    }
                }
            }
            .onChange(of: locationDelegate.userLocation) {
                if let updated = locationDelegate.userLocation {
                    withAnimation {
                        position = .region(MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: updated.latitude, longitude: updated.longitude),
                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                        ))
                    }
                    hasCenteredMap = true 
                    Task {
                        
                        await fetchYelpTrails(near: CLLocationCoordinate2D(
                            latitude: updated.latitude,
                            longitude: updated.longitude
                        ))
                    }
                }
            }

            if let trail = selectedTrail {
                VStack {
                    Spacer()
                    VStack(spacing: 10) {
                        Text(trail.name)
                            .font(.headline)

                        if let imageURL = trail.imageURL, let url = URL(string: imageURL) {
                            AsyncImage(url: url) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(height: 160)
                            .cornerRadius(10)
                        } else {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 160)
                                .overlay(Text("Trail Preview").foregroundColor(.white))
                                .cornerRadius(10)
                        }

                        if !trail.distance.isEmpty {
                            Text("Distance: \(trail.distance)")
                        }

                        if !trail.elevationGain.isEmpty {
                            Text("Elevation Gain: \(trail.elevationGain)")
                        }

                        if let rating = trail.starRating {
                            Text("Rating: \(String(format: "%.1f", rating))/5")
                        }

                        if let count = trail.reviewCount {
                            Text("Reviews: \(count)")
                        }

                        if !trail.estimatedTime.isEmpty {
                            Text("Estimated Time: \(trail.estimatedTime)")
                        }

                        if let isGoodForKids = trail.isGoodForKids, isGoodForKids {
                            Label("Good for Kids", systemImage: "figure.2.and.child.holdinghands")
                        }

                        if trail.isPetFriendly == true {
                            Label("Dogs Allowed", systemImage: "pawprint")
                        }


                        if let hasParking = trail.hasParkingLot, hasParking {
                            Label("Parking Lot", systemImage: "car")
                        }

                        if let hasBikeParking = trail.hasBikeParking, hasBikeParking {
                            Label("Bike Parking", systemImage: "bicycle")
                        }

                        Button("Show Route") {
                            if let coordinate = trail.coordinate {
                                calculateRoute(to: coordinate)
                            }
                        }

                        Button("Save to Wishlist") {
                            viewModel.saveHike(trail)
                            selectedTrail = nil
                        }
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(12)
                    .padding()
                }
                .transition(.move(edge: .bottom))
            }
        }
    }

    func fetchYelpTrails(near coordinate: CLLocationCoordinate2D) async {
        let trails = await YelpTrailService.fetchTrails(near: coordinate)
        yelpTrails = trails
    }

    func calculateRoute(to destinationCoordinate: CLLocationCoordinate2D) {
        guard let userLocation = locationManager.location else { return }

        let sourcePlacemark = MKPlacemark(coordinate: userLocation.coordinate)
        let destinationPlacemark = MKPlacemark(coordinate: destinationCoordinate)

        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: sourcePlacemark)
        request.destination = MKMapItem(placemark: destinationPlacemark)
        request.transportType = .walking

        let directions = MKDirections(request: request)
        directions.calculate { response, error in
            if let route = response?.routes.first {
                DispatchQueue.main.async {
                    self.route = route
                    self.routeStart = route.steps.first?.polyline.coordinate
                    self.routeEnd = route.steps.last?.polyline.coordinate
                    zoomToFitRoute(route)
                }
            }
        }
    }

    func zoomToFitRoute(_ route: MKRoute) {
        let rect = route.polyline.boundingMapRect
        let region = MKCoordinateRegion(rect)
        withAnimation {
            position = .region(region)
        }
    }
}
