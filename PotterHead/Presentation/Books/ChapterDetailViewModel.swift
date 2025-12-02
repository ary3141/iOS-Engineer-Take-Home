//
//  ChapterDetailViewModel.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//

import Foundation
import Combine
@MainActor
final class ChapterDetailViewModel: ObservableObject {
    @Published var chapter: Chapter?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repo: PotterRepository
    private let bookId: String
    private let chapterId: String

    init(bookId: String, chapterId: String, repo: PotterRepository? = nil, initialChapter: Chapter? = nil) {
        self.bookId = bookId
        self.chapterId = chapterId
        self.repo = repo ?? PotterRepositoryImpl()
        self.chapter = initialChapter
    }

    func load() {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        Task {
            do {
                // If you later add a dedicated API call for chapter detail, replace this with it.
                let (_, chapters) = try await repo.fetchBookDetail(bookId: bookId)
                if let found = chapters.first(where: { $0.id == chapterId }) {
                    self.chapter = found
                } else {
                    self.errorMessage = "Chapter not found."
                }
            } catch {
                print("ChapterDetailViewModel.load error:", error)
                self.errorMessage = "Failed to load chapter."
            }
            self.isLoading = false
        }
    }

    func retry() { load() }
}
