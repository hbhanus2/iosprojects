//
//  BookViewModel.swift
//  
//
//  Created by Harsh Bhanushali on 4/23/25.
//


import Foundation

class BookViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var currentIndex = 0

    func addBook(title: String, author: String, genre: String, price: Double) {
        books.append(Book(title: title, author: author, genre: genre, price: price))
    }

    func deleteBook(byTitle title: String) {
        books.removeAll { $0.title.lowercased() == title.lowercased() }
    }

    func searchBook(byTitle title: String) -> Book? {
        return books.first { $0.title.lowercased() == title.lowercased() }
    }

    func searchBook(byGenre genre: String) -> [Book] {
        return books.filter { $0.genre.lowercased() == genre.lowercased() }
    }

    func updateBook(bookID: UUID, newBook: Book) {
        if let index = books.firstIndex(where: { $0.id == bookID }) {
            books[index] = newBook
        }
    }


    func nextBook() -> Bool {
        if currentIndex < books.count - 1 {
            currentIndex += 1
            return true
        }
        return false
    }

    func previousBook() -> Bool {
        if currentIndex > 0 {
            currentIndex -= 1
            return true
        }
        return false
    }

    var currentBook: Book? {
        books.isEmpty ? nil : books[currentIndex]
    }
}
