//
//  SpellResponse.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import Foundation

typealias SpellListResponse = JSONAPIResponse<[JSONAPIResource<SpellAttributes>]>
typealias SpellDetailResponse = JSONAPIResponse<JSONAPIResource<SpellAttributes>>

extension SpellListResponse {
    func toDomainModels() -> [Spell] {
        switch self.data {
        case let resources as [JSONAPIResource<SpellAttributes>]:
            return resources.map { Spell(resource: $0) }
        default:
            return []
        }
    }
}
