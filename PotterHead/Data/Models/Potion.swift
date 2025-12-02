//
//  Potion.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct PotionAttributes: Decodable {
    let name: String?
    let effect: String?
    let difficulty: String?
    let description: String?
    let image: ImageInfo?
}

struct Potion: Identifiable {
    let id: String
    let name: String
    let effect: String?
    let difficulty: String?
    let description: String?
    let imageURL: URL?

    init(resource: JSONAPIResource<PotionAttributes>) {
        self.id = resource.id
        self.name = resource.attributes.name ?? "Unknown Potion"
        self.effect = resource.attributes.effect
        self.difficulty = resource.attributes.difficulty
        self.description = resource.attributes.description
        self.imageURL = resource.attributes.image?.url
    }
}

typealias PotionResource = JSONAPIResource<PotionAttributes>
