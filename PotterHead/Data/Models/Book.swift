//
//  Book.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

// MARK: - Attributes from API
struct BookAttributes: Decodable {
    let title: String?
    let isbn: String?
    let publisher: String?
    let publishedAt: String? // raw date string; parse in UI if needed
    let summary: String?
    let image: ImageInfo?

    // Add other attributes as needed
}

// MARK: - Domain model for UI
struct Book: Identifiable {
    let id: String
    let title: String
    let isbn: String?
    let publisher: String?
    let publishedAt: String?
    let summary: String?
    let imageURL: URL?

    init(resource: JSONAPIResource<BookAttributes>) {
        self.id = resource.id
        self.title = resource.attributes.title ?? "Untitled"
        self.isbn = resource.attributes.isbn
        self.publisher = resource.attributes.publisher
        self.publishedAt = resource.attributes.publishedAt
        self.summary = resource.attributes.summary
        self.imageURL = resource.attributes.image?.url
    }
}

typealias BookResource = JSONAPIResource<BookAttributes>
