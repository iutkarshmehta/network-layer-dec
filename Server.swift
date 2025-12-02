//
//  File.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 03/12/25.
//

import Foundation

enum Server {
    case jsonPlaceholder
}

extension Server {
    var baseURL: String {
    switch self {
        case .jsonPlaceholder:
            return "https://jsonplaceholder.typicode.com"
        }
    }
}

extension Server {
    func url(_ endpoint: Endpoint) throws -> URL {
        let fullPath = baseURL + endpoint.path
        guard let url = URL(string: fullPath) else {
            throw APIError.invalidURL
        }
        return url
    }
}
