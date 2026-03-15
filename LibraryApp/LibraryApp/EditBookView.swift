//
//  EditBookView.swift
//  
//
//  Created by Harsh Bhanushali on 4/23/25.
//


import SwiftUI

struct EditBookView: View {
    @State var book: Book
    @ObservedObject var viewModel: BookViewModel
    var dismiss: () -> Void

    var body: some View {
        NavigationView {
            Form {
                TextField("Title", text: $book.title)
                TextField("Author", text: $book.author)
                TextField("Genre", text: $book.genre)
                TextField("Price", value: $book.price, formatter: NumberFormatter())
                    .keyboardType(.decimalPad)

                Button("Save Changes") {
                    viewModel.updateBook(bookID: book.id, newBook: book)
                    dismiss()
                }
            }
            .navigationTitle("Edit Book")
            .navigationBarItems(trailing: Button("Cancel") { dismiss() })
        }
    }
}
