//
//  ContentView.swift
//  LibraryApp
//
//  Created by Harsh Bhanushali on 2/13/25.
//

import SwiftUI

struct BookListView: View {
    @StateObject private var viewModel = BookViewModel()
    @State private var showAddBook = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var searchTitle = ""
    @State private var showEditBook = false
    @State private var bookToEdit: Book? = nil
    @State private var searchResult: Book? = nil

    var body: some View {
        NavigationView {
            VStack {
               if let currentBook = viewModel.currentBook {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("📘 Title: \(currentBook.title)")
                        Text("✍️ Author: \(currentBook.author)")
                        Text("📚 Genre: \(currentBook.genre)")
                        Text("💲 Price: $\(String(format: "%.2f", currentBook.price))")
                    }
                    .padding()
                } else {
                    Text("🗃️ No books to show")
                        .padding()
                }
                Spacer(minLength:40.0)
                TextField("🔎Enter book title", text: $searchTitle)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                Spacer()
            }
            .navigationTitle("Bookshelf")
            
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    Button("Add") {
                        showAddBook = true
                    }
                    Button("Delete") {
                        if !searchTitle.isEmpty {
                            viewModel.deleteBook(byTitle: searchTitle)
                            alertMessage = "Deleted"
                            showAlert = true
                        }
                    }
                    
                    Button("Search") {
                        if let book = viewModel.searchBook(byTitle: searchTitle) {
                            searchResult = book
                            alertMessage = "Book found, Title: \(book.title), Author: \(book.author), Genre: \(book.genre), Price: $\(book.price)"
                        } else {
                            alertMessage = "Book not found."
                        }
                        showAlert = true
                    }
                    Button("Edit") {
                               if let book = viewModel.searchBook(byTitle: searchTitle) {
                                   bookToEdit = book
                                   showEditBook = true
                               } else {
                                   alertMessage = "Book not found"
                                   showAlert = true
                               }
                           }

                    Button("Previous") {
                        let moved = viewModel.previousBook()
                        if !moved {
                            alertMessage = "At the first book in the list"
                            showAlert = true
                        }
                    }

                    Button("Next") {
                        let moved = viewModel.nextBook()
                        if !moved {
                            alertMessage = "At the last book in the list"
                            showAlert = true
                        }
                    }

                   
                    
                }
            }
            .alert("Result", isPresented: $showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
            .sheet(isPresented: $showAddBook) {
                AddBookView(viewModel: viewModel)
            }
            .sheet(isPresented: $showEditBook) {
                if let bookToEdit = bookToEdit {
                    EditBookView(book: bookToEdit, viewModel: viewModel, dismiss: {
                        self.showEditBook = false
                    })
                }
            }
            .padding()
        }
    }
}


#Preview {
    BookListView()
        .modelContainer(for: Item.self, inMemory: true)
}
