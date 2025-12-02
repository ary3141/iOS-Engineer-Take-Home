//
//  Movie.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct MovieAttributes: Decodable {
    let title: String?
    let releaseDate: String?
    let runtime: Int?
    let summary: String?
    let image: ImageInfo?
}

struct Movie: Identifiable {
    let id: String
    let title: String
    let releaseDate: String?
    let runtime: Int?
    let summary: String?
    let imageURL: URL?

    init(resource: JSONAPIResource<MovieAttributes>) {
        self.id = resource.id
        self.title = resource.attributes.title ?? "Untitled"
        self.releaseDate = resource.attributes.releaseDate
        self.runtime = resource.attributes.runtime
        self.summary = resource.attributes.summary
        self.imageURL = resource.attributes.image?.url
    }
}

typealias MovieResource = JSONAPIResource<MovieAttributes>
