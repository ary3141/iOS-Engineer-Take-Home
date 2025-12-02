//
//  Chapter.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct ChapterAttributes: Decodable {
    let title: String?
    let summary: String?
    let position: Int?
}

struct Chapter: Identifiable {
    let id: String
    let title: String
    let summary: String?
    let position: Int?

    init(resource: JSONAPIResource<ChapterAttributes>) {
        self.id = resource.id
        self.title = resource.attributes.title ?? "Untitled Chapter"
        self.summary = resource.attributes.summary
        self.position = resource.attributes.position
    }
}

typealias ChapterResource = JSONAPIResource<ChapterAttributes>
typealias ChapterListResponse = JSONAPIResponse<[ChapterResource]>
