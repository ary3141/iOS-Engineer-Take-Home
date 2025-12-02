//
//  MovieDetailViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class MovieDetailViewModel: ObservableObject {
    @Published var movie: Movie?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let movieId: String

    init(movieId: String, repo: PotterRepository? = nil, initialMovie: Movie? = nil) {
        self.movieId = movieId
        self.repo = repo ?? PotterRepositoryImpl()
        self.movie = initialMovie
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                let fetched = try await repo.fetchMovieDetail(id: movieId)
                self.movie = fetched
            } catch {
                print("MovieDetailViewModel.load error:", error)
                self.errorMessage = "Failed to load movie."
            }
            self.isLoading = false
        }
    }

    func retry() { load() }
}
