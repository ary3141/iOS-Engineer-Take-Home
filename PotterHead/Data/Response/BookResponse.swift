//
//  BookResponse.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import Foundation

typealias BookListResponse = JSONAPIResponse<[JSONAPIResource<BookAttributes>]>
typealias BookDetailResponse = JSONAPIResponse<JSONAPIResource<BookAttributes>>

extension BookListResponse {
    func toDomainModels() -> [Book] {
        switch self.data {
        case let resources as [JSONAPIResource<BookAttributes>]:
            return resources.map { Book(resource: $0) }
        default:
            return []
        }
    }
}
