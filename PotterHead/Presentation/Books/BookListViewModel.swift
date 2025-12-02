//
//  BookListViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class BookListViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasMore = true

    private let repo: PotterRepository
    private(set) var pageNumber = 1
    private let pageSize: Int

    init(repo: PotterRepository? = nil, pageSize: Int = 10) {
        self.repo = repo ?? PotterRepositoryImpl()
        self.pageSize = pageSize
    }

    func loadNext() async {
        guard !isLoading, hasMore else { return }
        isLoading = true
        errorMessage = nil

        do {
            let (fetched, links) = try await repo.fetchBooks(pageSize: pageSize, pageNumber: pageNumber)
            if pageNumber == 1 {
                books = fetched
            } else {
                books.append(contentsOf: fetched)
            }

            // Uses links.next presence to detect more pages
            hasMore = (links?.next != nil)
            if hasMore { pageNumber += 1 }
        } catch {
            errorMessage = "Failed to load books."
            print("BookListViewModel.loadNext error:", error)
        }

        isLoading = false
    }

    func refresh() {
        pageNumber = 1
        hasMore = true
        books.removeAll()
        Task { await loadNext() }
    }
}
