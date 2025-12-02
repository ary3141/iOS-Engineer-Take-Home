//
//  CharacterDetailViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class CharacterDetailViewModel: ObservableObject {
    @Published var character: Character?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let characterId: String

    init(characterId: String, repo: PotterRepository? = nil, initialCharacter: Character? = nil) {
        self.characterId = characterId
        self.repo = repo ?? PotterRepositoryImpl()
        self.character = initialCharacter
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                let fetched = try await repo.fetchCharacterDetail(id: characterId)
                self.character = fetched
            } catch {
                print("CharacterDetailViewModel.load error:", error)
                self.errorMessage = "Failed to load character."
            }
            self.isLoading = false
        }
    }

    func retry() { load() }
}
