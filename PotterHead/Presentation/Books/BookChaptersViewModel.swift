//
//  BookChaptersViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//

import Foundation
import Combine

@MainActor
final class BookChaptersViewModel: ObservableObject {
    @Published var book: Book?
    @Published var chapters: [Chapter] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let bookId: String

    init(bookId: String, repo: PotterRepository? = nil, initialBook: Book? = nil) {
        self.bookId = bookId
        self.repo = repo ?? PotterRepositoryImpl()
        self.book = initialBook
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                let (fetchedBook, fetchedChapters) = try await repo.fetchBookDetail(bookId: bookId)

                if fetchedBook.id.isEmpty {
                    self.errorMessage = "Invalid book data from server."
                    self.isLoading = false
                    return
                }

                self.book = fetchedBook
                self.chapters = fetchedChapters.sorted { lhs, rhs in
                    let lPos = lhs.position ?? Int.max
                    let rPos = rhs.position ?? Int.max
                    if lPos != rPos {
                        return lPos < rPos
                    }
    
                    if lhs.title != rhs.title {
                        return lhs.title < rhs.title
                    }
        
                    return lhs.id < rhs.id
                }

            } catch {
                print("BookChaptersViewModel.load error:", error)
                if let net = error as? NetworkError {
                    switch net {
                    case .notFound:
                        errorMessage = "Book not found."
                    case .unauthorized:
                        errorMessage = "Unauthorized. Check API credentials."
                    default:
                        errorMessage = "Failed to load chapters."
                    }
                } else {
                    errorMessage = "Failed to load chapters."
                }
            }

            self.isLoading = false
        }
    }

    func retry() {
        load()
    }
}
