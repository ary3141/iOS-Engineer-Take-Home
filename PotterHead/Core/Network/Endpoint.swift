//
//  HTTPMethod.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}

struct Endpoint {
    let baseURL: URL
    let path: String
    let method: HTTPMethod
    let queryItems: [URLQueryItem]?
    let headers: [String: String]?
    let body: Data?

    init(baseURL: URL = URL(string: "https://api.potterdb.com/v1")!,
         path: String,
         method: HTTPMethod = .get,
         queryItems: [URLQueryItem]? = nil,
         headers: [String: String]? = nil,
         body: Data? = nil) {
        self.baseURL = baseURL
        self.path = path
        self.method = method
        self.queryItems = queryItems
        self.headers = headers
        self.body = body
    }

    static var books: Endpoint { Endpoint(path: "/books") }
    static var characters: Endpoint { Endpoint(path: "/characters") }
    static var movies: Endpoint { Endpoint(path: "/movies") }
    static var potions: Endpoint { Endpoint(path: "/potions") }
    static var spells: Endpoint { Endpoint(path: "/spells") }
    static func bookDetail(id: String) -> Endpoint { Endpoint(path: "/books/\(id)") }

    func asURLRequest() throws -> URLRequest {
        guard var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true) else {
            throw NetworkError.invalidURL
        }

        // Build path without overlapping access to components
        let basePath = components.path
        let normalizedPath: String
        if path.first == "/" {
            normalizedPath = basePath + path
        } else {
            normalizedPath = basePath + "/" + path
        }
        components.path = normalizedPath
        components.queryItems = queryItems

        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.httpBody = body
        request.timeoutInterval = 30

        request.setValue("application/json", forHTTPHeaderField: "Accept")
        if body != nil {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }

        return request
    }
}
