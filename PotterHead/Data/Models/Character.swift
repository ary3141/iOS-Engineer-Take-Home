//
//  Character.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct CharacterAttributes: Decodable {
    let name: String?
    let house: String?
    let species: String?
    let gender: String?
    let birth: String?
    let eyeColour: String?
    let hairColour: String?
    let image: ImageInfo?
    let bio: String? // or summary/description depending on API
}

struct Character: Identifiable {
    let id: String
    let name: String
    let house: String?
    let species: String?
    let gender: String?
    let birth: String?
    let eyeColour: String?
    let hairColour: String?
    let imageURL: URL?
    let bio: String?

    init(resource: JSONAPIResource<CharacterAttributes>) {
        self.id = resource.id
        self.name = resource.attributes.name ?? "Unknown"
        self.house = resource.attributes.house
        self.species = resource.attributes.species
        self.gender = resource.attributes.gender
        self.birth = resource.attributes.birth
        self.eyeColour = resource.attributes.eyeColour
        self.hairColour = resource.attributes.hairColour
        self.imageURL = resource.attributes.image?.url
        self.bio = resource.attributes.bio
    }
}

typealias CharacterResource = JSONAPIResource<CharacterAttributes>
