//
//  JSONAPI.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

public struct JSONAPIResource<T: Decodable>: Decodable {
    public let id: String
    public let type: String?
    public let attributes: T
    public let relationships: [String: JSONAPIRelationship]?

}

public struct JSONAPIRelationship: Decodable {
    private enum DataField: Decodable {
        case single(JSONAPIIdentifier)
        case multiple([JSONAPIIdentifier])

        init(from decoder: Decoder) throws {
            let container = try decoder.singleValueContainer()

            if let arr = try? container.decode([JSONAPIIdentifier].self) {
                self = .multiple(arr)
                return
            }
            let single = try container.decode(JSONAPIIdentifier.self)
            self = .single(single)
        }

        var identifiers: [JSONAPIIdentifier] {
            switch self {
            case .single(let i): return [i]
            case .multiple(let arr): return arr
            }
        }
    }

    private let dataField: DataField?
    public var identifiers: [JSONAPIIdentifier] {
        dataField?.identifiers ?? []
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.data) {
            self.dataField = try container.decode(DataField.self, forKey: .data)
        } else {
            self.dataField = nil
        }
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

public struct JSONAPIIdentifier: Decodable {
    public let id: String
    public let type: String?
}

public struct JSONAPIResponse<T: Decodable>: Decodable {
    public let data: T
    public let links: PaginationLinks?
}

public struct PaginationLinks: Decodable {
    public let first: URL?
    public let last: URL?
    public let prev: URL?
    public let next: URL?
}
