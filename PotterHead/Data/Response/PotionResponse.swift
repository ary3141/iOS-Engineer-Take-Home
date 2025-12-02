//
//  PotionResponse.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import Foundation

typealias PotionListResponse = JSONAPIResponse<[JSONAPIResource<PotionAttributes>]>
typealias PotionDetailResponse = JSONAPIResponse<JSONAPIResource<PotionAttributes>>

extension PotionListResponse {
    func toDomainModels() -> [Potion] {
        switch self.data {
        case let resources as [JSONAPIResource<PotionAttributes>]:
            return resources.map { Potion(resource: $0) }
        default:
            return []
        }
    }
}
