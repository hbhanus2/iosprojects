//
//  Book.swift
//  
//
//  Created by Harsh Bhanushali on 4/23/25.
//


import Foundation

struct Book: Identifiable, Equatable {
    var id: UUID = UUID()
    var title: String
    var author: String
    var genre: String
    var price: Double
}
