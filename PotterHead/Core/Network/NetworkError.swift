//
//  NetworkError.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case emptyData
    case decodingFailed(Error)
    case unauthorized
    case notFound
    case serverError(statusCode: Int)
    case unexpectedStatusCode(statusCode: Int, data: Data)
    case transport(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .invalidResponse:
            return "Invalid response."
        case .emptyData:
            return "No data received."
        case .decodingFailed(let err):
            return "Failed decoding response: \(err.localizedDescription)"
        case .unauthorized:
            return "Unauthorized (401)."
        case .notFound:
            return "Resource not found (404)."
        case .serverError(let code):
            return "Server error (\(code))."
        case .unexpectedStatusCode(let code, _):
            return "Unexpected status code: \(code)."
        case .transport(let err):
            return "Transport error: \(err.localizedDescription)"
        }
    }
}
