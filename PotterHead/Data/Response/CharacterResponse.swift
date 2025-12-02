//
//  CharacterResponse.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import Foundation

typealias CharacterListResponse = JSONAPIResponse<[JSONAPIResource<CharacterAttributes>]>
typealias CharacterDetailResponse = JSONAPIResponse<JSONAPIResource<CharacterAttributes>>

extension CharacterListResponse {
    func toDomainModels() -> [Character] {
        switch self.data {
        case let resources as [JSONAPIResource<CharacterAttributes>]:
            return resources.map { Character(resource: $0) }
        default:
            return []
        }
    }
}
