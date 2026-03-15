//
//  AddBookView.swift
//  
//
//  Created by Harsh Bhanushali on 4/23/25.
//


import SwiftUI

struct AddBookView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: BookViewModel
    @State private var title = ""
    @State private var author = ""
    @State private var genre = ""
    @State private var price = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("Title", text: $title)
                TextField("Author", text: $author)
                TextField("Genre", text: $genre)
                TextField("Price", text: $price)
                    .keyboardType(.decimalPad)

                Button("Save") {
                    if let priceValue = Double(price) {
                        viewModel.addBook(title: title, author: author, genre: genre, price: priceValue)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Add Book")
            .navigationBarItems(trailing: Button("Cancel") { dismiss() })
        }
    }
}
