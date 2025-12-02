//
//  CharacterListViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class CharacterListViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasMore = true
    @Published var sortAscending: Bool = true {
        didSet { refresh() } // auto-refresh when user toggles sort
    }

    private let repo: PotterRepository
    private(set) var pageNumber = 1
    private let pageSize: Int

    init(repo: PotterRepository? = nil, pageSize: Int = 20, defaultAscending: Bool = true) {
        self.repo = repo ?? PotterRepositoryImpl()
        self.pageSize = pageSize
        self.sortAscending = defaultAscending
    }

    /// build sort string for API: "name" or "-name"
    private var sortParam: String {
        sortAscending ? "name" : "-name"
    }

    func loadNext() async {
        guard !isLoading, hasMore else { return }
        isLoading = true
        errorMessage = nil

        do {
            let (fetched, links) = try await repo.fetchCharacters(pageSize: pageSize, pageNumber: pageNumber, sort: sortParam, filters: nil)
            if pageNumber == 1 {
                characters = fetched
            } else {
                characters.append(contentsOf: fetched)
            }

            hasMore = (links?.next != nil)
            if hasMore { pageNumber += 1 }
        } catch {
            errorMessage = "Failed to load characters."
            print("CharacterListViewModel.loadNext error:", error)
        }

        isLoading = false
    }

    func refresh() {
        pageNumber = 1
        hasMore = true
        characters.removeAll()
        Task { await loadNext() }
    }

    /// toggle sort order (A→Z / Z→A)
    func toggleSort() {
        sortAscending.toggle()
    }
}
