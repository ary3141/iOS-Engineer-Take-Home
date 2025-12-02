//
//  PotterRepository.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

protocol PotterRepository {
    func fetchBooks(pageSize: Int?, pageNumber: Int?) async throws -> ([Book], PaginationLinks?)
    func fetchBookDetail(bookId: String) async throws -> (book: Book, chapters: [Chapter])
    func fetchCharacters(pageSize: Int?,
                         pageNumber: Int?,
                         sort: String?,
                         filters: [String: String]?) async throws -> ([Character], PaginationLinks?)

    func fetchCharacterDetail(id: String) async throws -> Character
    func fetchMovies(pageSize: Int?, pageNumber: Int?) async throws -> ([Movie], PaginationLinks?)
    func fetchMovieDetail(id: String) async throws -> Movie

    func fetchPotions(pageSize: Int?, pageNumber: Int?) async throws -> ([Potion], PaginationLinks?)
    func fetchPotionDetail(id: String) async throws -> Potion

    func fetchSpells(pageSize: Int?, pageNumber: Int?) async throws -> ([Spell], PaginationLinks?)
    func fetchSpellDetail(id: String) async throws -> Spell
}
