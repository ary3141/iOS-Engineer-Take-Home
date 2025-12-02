////
////  HomeRecommendationViewModel.swift
////  PotterHead2
////
////  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
////

import Foundation
import Combine

@MainActor
final class HomeRecommendationViewModel: ObservableObject {
    enum Recommendation: Identifiable {
        case book(Book)
        case character(Character)
        case movie(Movie)
        case potion(Potion)
        case spell(Spell)

        var id: String {
            switch self {
            case .book(let b): return "book:\(b.id)"
            case .character(let c): return "char:\(c.id)"
            case .movie(let m): return "movie:\(m.id)"
            case .potion(let p): return "potion:\(p.id)"
            case .spell(let s): return "spell:\(s.id)"
            }
        }

        var title: String {
            switch self {
            case .book(let b): return b.title
            case .character(let c): return c.name
            case .movie(let m): return m.title
            case .potion(let p): return p.name
            case .spell(let s): return s.name
            }
        }

        var subtitle: String? {
            switch self {
            case .book(let b): return b.summary
            case .character(let c): return c.bio
            case .movie(let m): return m.summary
            case .potion(let p): return p.effect
            case .spell(let s): return s.effect
            }
        }

        var imageURL: URL? {
            switch self {
            case .book(let b): return b.imageURL
            case .character(let c): return c.imageURL
            case .movie(let m): return m.imageURL
            case .potion(let p): return p.imageURL
            case .spell(let s): return s.imageURL
            }
        }
    }

    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var recommendation: Recommendation?

    private let repo: PotterRepository
    private var lastRecommendation: Recommendation?

    private let pageSize = 6

    init(repo: PotterRepository? = nil) {
        self.repo = repo ?? PotterRepositoryImpl()
    }
    func fetchRecommendation(forceRefresh: Bool = true) {
        if !forceRefresh, let cached = lastRecommendation {
            self.recommendation = cached
            self.errorMessage = nil
            return
        }

        isLoading = true
        errorMessage = nil
        recommendation = nil

        Task {
    
            async let booksResult = try? repo.fetchBooks(pageSize: pageSize, pageNumber: 1)
            async let charsResult = try? repo.fetchCharacters(pageSize: pageSize, pageNumber: 1, sort: "name", filters: nil)
            async let moviesResult = try? repo.fetchMovies(pageSize: pageSize, pageNumber: 1)
            async let potionsResult = try? repo.fetchPotions(pageSize: pageSize, pageNumber: 1)
            async let spellsResult = try? repo.fetchSpells(pageSize: pageSize, pageNumber: 1)

            let books = (try? await booksResult)?.0 ?? []
            let chars = (try? await charsResult)?.0 ?? []
            let movies = (try? await moviesResult)?.0 ?? []
            let potions = (try? await potionsResult)?.0 ?? []
            let spells = (try? await spellsResult)?.0 ?? []

            var candidates: [Recommendation] = []
            candidates.append(contentsOf: books.map { .book($0) })
            candidates.append(contentsOf: chars.map { .character($0) })
            candidates.append(contentsOf: movies.map { .movie($0) })
            candidates.append(contentsOf: potions.map { .potion($0) })
            candidates.append(contentsOf: spells.map { .spell($0) })

            // Deduplicate (optional)
            var seenIds = Set<String>()
            candidates = candidates.filter {
                let id = $0.id
                if seenIds.contains(id) { return false }
                seenIds.insert(id)
                return true
            }

            if candidates.isEmpty {
                self.errorMessage = "No items available for recommendation. Try again later."
                self.isLoading = false
                return
            }

            let pick = candidates.randomElement()!

            self.recommendation = pick
            self.lastRecommendation = pick
            self.isLoading = false
        }
    }

    func refreshInBackground() {
        if lastRecommendation != nil {
            self.recommendation = lastRecommendation
            self.errorMessage = nil
            fetchRecommendation(forceRefresh: true)
        } else {
            fetchRecommendation(forceRefresh: true)
        }
    }
}
