//
//  ImageInfo.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

struct ImageInfo: Decodable {
    let url: URL?

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let urlString = try? container.decode(String.self),
           let u = URL(string: urlString) {
            self.url = u
            return
        }
        if let obj = try? container.decode([String: String].self),
           let s = obj["url"],
           let u = URL(string: s) {
            self.url = u
            return
        }
        self.url = nil
    }
}
