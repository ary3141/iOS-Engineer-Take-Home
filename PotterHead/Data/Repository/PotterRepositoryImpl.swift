//
//  PotterRepositoryImpl.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

@MainActor
final class PotterRepositoryImpl: PotterRepository {
    private let client: APIClient
    private let base = URL(string: "https://api.potterdb.com/v1")!
    
    init(client: APIClient? = nil) {
        self.client = client ?? .shared
    }

    // MARK: - Helpers

    private func pageQueryItems(size: Int?, number: Int?) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
        if let s = size { items.append(URLQueryItem(name: "page[size]", value: "\(s)")) }
        if let n = number { items.append(URLQueryItem(name: "page[number]", value: "\(n)")) }
        return items
    }

    private func filterQueryItems(_ filters: [String: String]?) -> [URLQueryItem] {
        guard let filters = filters else { return [] }
        return filters.map { URLQueryItem(name: "filter[\($0.key)]", value: $0.value) }
    }

    // MARK: - Books

    func fetchBooks(pageSize: Int? = nil, pageNumber: Int? = nil) async throws -> ([Book], PaginationLinks?) {
        let qs = pageQueryItems(size: pageSize, number: pageNumber)
        let endpoint = Endpoint(baseURL: base, path: "/books", queryItems: qs)
        let resp: BookListResponse = try await client.request(endpoint)
        // resp.data is [JSONAPIResource<BookAttributes>]
        let resources = resp.data
        let books = resources.map { Book(resource: $0) }
        return (books, resp.links)
    }

    func fetchBookDetail(bookId: String) async throws -> (book: Book, chapters: [Chapter]) {
        let bookEndpoint = Endpoint(baseURL: base, path: "/books/\(bookId)")
        let chaptersEndpoint = Endpoint(baseURL: base, path: "/books/\(bookId)/chapters")

        let bResp: BookDetailResponse = try await client.request(bookEndpoint)
        let cResp: ChapterListResponse = try await client.request(chaptersEndpoint)

        let bookResource = bResp.data
        let book = Book(resource: bookResource)
        let chapters = cResp.data.map { Chapter(resource: $0) }

        return (book, chapters)
    }

    // MARK: - Characters

    func fetchCharacters(pageSize: Int? = nil,
                         pageNumber: Int? = nil,
                         sort: String? = nil,
                         filters: [String: String]? = nil) async throws -> ([Character], PaginationLinks?) {
        var qs = pageQueryItems(size: pageSize, number: pageNumber)
        qs.append(contentsOf: filterQueryItems(filters))
        if let s = sort {
            qs.append(URLQueryItem(name: "sort", value: s))
        }

        let endpoint = Endpoint(baseURL: base, path: "/characters", queryItems: qs)
        let resp: CharacterListResponse = try await client.request(endpoint)
        let resources = resp.data
        let characters = resources.map { Character(resource: $0) }
        return (characters, resp.links)
    }

    func fetchCharacterDetail(id: String) async throws -> Character {
        let endpoint = Endpoint(baseURL: base, path: "/characters/\(id)")
        let resp: CharacterDetailResponse = try await client.request(endpoint)
        let resource = resp.data
        return Character(resource: resource)
    }

    // MARK: - Movies

    func fetchMovies(pageSize: Int? = nil, pageNumber: Int? = nil) async throws -> ([Movie], PaginationLinks?) {
        let qs = pageQueryItems(size: pageSize, number: pageNumber)
        let endpoint = Endpoint(baseURL: base, path: "/movies", queryItems: qs)
        let resp: MovieListResponse = try await client.request(endpoint)
        let movies = resp.data.map { Movie(resource: $0) }
        return (movies, resp.links)
    }

    func fetchMovieDetail(id: String) async throws -> Movie {
        let endpoint = Endpoint(baseURL: base, path: "/movies/\(id)")
        let resp: MovieDetailResponse = try await client.request(endpoint)
        return Movie(resource: resp.data)
    }

    // MARK: - Potions

    func fetchPotions(pageSize: Int? = nil, pageNumber: Int? = nil) async throws -> ([Potion], PaginationLinks?) {
        let qs = pageQueryItems(size: pageSize, number: pageNumber)
        let endpoint = Endpoint(baseURL: base, path: "/potions", queryItems: qs)
        let resp: PotionListResponse = try await client.request(endpoint)
        let potions = resp.data.map { Potion(resource: $0) }
        return (potions, resp.links)
    }

    func fetchPotionDetail(id: String) async throws -> Potion {
        let endpoint = Endpoint(baseURL: base, path: "/potions/\(id)")
        let resp: PotionDetailResponse = try await client.request(endpoint)
        return Potion(resource: resp.data)
    }

    // MARK: - Spells

    func fetchSpells(pageSize: Int? = nil, pageNumber: Int? = nil) async throws -> ([Spell], PaginationLinks?) {
        let qs = pageQueryItems(size: pageSize, number: pageNumber)
        let endpoint = Endpoint(baseURL: base, path: "/spells", queryItems: qs)
        let resp: SpellListResponse = try await client.request(endpoint)
        let spells = resp.data.map { Spell(resource: $0) }
        return (spells, resp.links)
    }

    func fetchSpellDetail(id: String) async throws -> Spell {
        let endpoint = Endpoint(baseURL: base, path: "/spells/\(id)")
        let resp: SpellDetailResponse = try await client.request(endpoint)
        return Spell(resource: resp.data)
    }
}
