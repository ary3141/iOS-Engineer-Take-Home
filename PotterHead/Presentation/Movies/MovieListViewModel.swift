//
//  MovieListViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class MovieListViewModel: ObservableObject {
    @Published var movies: [Movie] = []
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
            let (fetched, links) = try await repo.fetchMovies(pageSize: pageSize, pageNumber: pageNumber)
            if pageNumber == 1 {
                movies = fetched
            } else {
                movies.append(contentsOf: fetched)
            }
            hasMore = (links?.next != nil)
            if hasMore { pageNumber += 1 }
        } catch {
            errorMessage = "Failed to load movies."
            print("MovieListViewModel.loadNext error:", error)
        }

        isLoading = false
    }

    func refresh() {
        pageNumber = 1
        hasMore = true
        movies.removeAll()
        Task { await loadNext() }
    }
}
