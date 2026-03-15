import SwiftUI
import MapKit

struct ContentView: View {
    @StateObject private var viewModel = ParkViewModel()
    @State private var searchText = ""
    @State private var selectedPark: Park?

    var body: some View {
        NavigationStack {
            VStack {
               
                Map(position: .constant(.region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default Center: San Francisco
                        span: MKCoordinateSpan(latitudeDelta: 1.0, longitudeDelta: 1.0)
                    )
                ))) {
                    ForEach(viewModel.searchResults, id: \.id) { park in
                        Annotation(park.name, coordinate: park.coordinate) {
                            VStack {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundColor(.red)
                                    .font(.title)
                                Text(park.name)
                                    .font(.caption)
                                    .padding(5)
                                    .background(Color.white.opacity(0.7))
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                            }
                        }
                    }
                }

                .frame(height: 250)
                .overlay(
                    TextField("Search parks (e.g., Golden Gate)", text: $searchText, onCommit: {
                        viewModel.searchParks(query: searchText, region: MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default region
                            span: MKCoordinateSpan(latitudeDelta: 1.0, longitudeDelta: 1.0)
                        ))
                    })
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                )
               .frame(height: 250)
                .overlay(
                    TextField("Search parks (e.g., Golden Gate)", text: $searchText, onCommit: {
                        viewModel.searchParks(query: searchText, region: MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default region
                            span: MKCoordinateSpan(latitudeDelta: 1.0, longitudeDelta: 1.0)
                        ))
                    })
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                )

                // Parks List
                List {
                    Section(header: Text("Favorite Parks")) {
                        ForEach(viewModel.favoriteParks) { park in
                            NavigationLink(destination: ParkDetailView(park: park)) {
                                HStack {
                                    Image(park.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 50, height: 50)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                    VStack(alignment: .leading) {
                                        Text(park.name).font(.headline)
                                        Text(park.location).font(.subheadline).foregroundColor(.gray)
                                    }
                                }
                            }
                        }
                        .onDelete(perform: viewModel.deletePark)
                    }
                }
                .listStyle(InsetGroupedListStyle())
                .navigationTitle("Favorite Parks")
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        EditButton()
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Add") {
                            viewModel.addDummyPark()
                        }
                    }
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
