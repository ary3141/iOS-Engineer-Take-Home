//
//  SpellDetailViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class SpellDetailViewModel: ObservableObject {
    @Published var spell: Spell?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let spellId: String

    init(spellId: String, repo: PotterRepository? = nil, initialSpell: Spell? = nil) {
        self.spellId = spellId
        self.repo = repo ?? PotterRepositoryImpl()
        self.spell = initialSpell
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true; errorMessage = nil
        Task {
            do {
                let fetched = try await repo.fetchSpellDetail(id: spellId)
                self.spell = fetched
            } catch {
                print("SpellDetailViewModel.load error:", error)
                self.errorMessage = "Failed to load spell."
            }
            self.isLoading = false
        }
    }

    func retry() { load() }
}
