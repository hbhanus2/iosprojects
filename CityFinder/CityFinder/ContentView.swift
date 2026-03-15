//
//  ContentView.swift
//  CityFinder
//
//  Created by Harsh Bhanushali on 4/1/25.
//
import SwiftData
import SwiftUI
import MapKit

struct ContentView: View {
    @StateObject private var viewModel = CityViewModel()
    @State private var searchQuery = ""
    @State private var isSearching = false
    
    var filteredCities: [City] {
        if searchQuery.isEmpty {
            return viewModel.cities
        } else {
            return viewModel.cities.filter { $0.name.lowercased().contains(searchQuery.lowercased()) }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack {
            
                Text("Find the City")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 20)
                    .padding(.bottom, 10)
                
              //text field
                TextField("Enter City", text: $searchQuery)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

             //search button
                Button(action: {
                    searchCity()
                }) {
                    Text("Search")
                        .font(.title2)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.bottom, 20)

            
                if viewModel.cities.isEmpty {
                    if isSearching {
                        Text("Searching...")
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        Text("Enter a city name to search.")
                            .foregroundColor(.gray)
                            .padding()
                    }
                } else {
                    List(filteredCities) { city in
                        NavigationLink(destination: CityMapView(city: city)) {
                            VStack(alignment: .leading) {
                                Text(city.name)
                                    .font(.headline)
                                Text("\(city.countryCode) - Population: \(city.population)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .navigationTitle("Cities")
                }
            }
            .onAppear {
               
                Task {
                    await viewModel.fetchCities(query:"")
                }
            }
        }
    }
    
    func searchCity() {
        guard !searchQuery.isEmpty else { return }
        isSearching = true
        
        Task {
            await viewModel.fetchCities(query: searchQuery)
            isSearching = false
        }
    }
}
//preview
#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
