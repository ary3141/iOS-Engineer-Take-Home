//
//  MovieResponse.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import Foundation

typealias MovieListResponse = JSONAPIResponse<[JSONAPIResource<MovieAttributes>]>
typealias MovieDetailResponse = JSONAPIResponse<JSONAPIResource<MovieAttributes>>

extension MovieListResponse {
    func toDomainModels() -> [Movie] {
        switch self.data {
        case let resources as [JSONAPIResource<MovieAttributes>]:
            return resources.map { Movie(resource: $0) }
        default:
            return []
        }
    }
}
