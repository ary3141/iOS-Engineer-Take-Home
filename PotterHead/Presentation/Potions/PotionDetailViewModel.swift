//
//  PotionDetailViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import Foundation
import Combine

@MainActor
final class PotionDetailViewModel: ObservableObject {
    @Published var potion: Potion?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let potionId: String

    init(potionId: String, repo: PotterRepository? = nil, initialPotion: Potion? = nil) {
        self.potionId = potionId
        self.repo = repo ?? PotterRepositoryImpl()
        self.potion = initialPotion
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true; errorMessage = nil
        Task {
            do {
                let fetched = try await repo.fetchPotionDetail(id: potionId)
                self.potion = fetched
            } catch {
                print("PotionDetailViewModel.load error:", error)
                self.errorMessage = "Failed to load potion."
            }
            self.isLoading = false
        }
    }

    func retry() { load() }
}
