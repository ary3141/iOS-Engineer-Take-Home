//
//  Spell.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct SpellAttributes: Decodable {
    let name: String?
    let incantation: String?
    let effect: String?
    let type: String?
    let image: ImageInfo?
}

struct Spell: Identifiable {
    let id: String
    let name: String
    let incantation: String?
    let effect: String?
    let type: String?
    let imageURL: URL?

    init(resource: JSONAPIResource<SpellAttributes>) {
        self.id = resource.id
        self.name = resource.attributes.name ?? "Unknown Spell"
        self.incantation = resource.attributes.incantation
        self.effect = resource.attributes.effect
        self.type = resource.attributes.type
        self.imageURL = resource.attributes.image?.url
    }
}

typealias SpellResource = JSONAPIResource<SpellAttributes>
