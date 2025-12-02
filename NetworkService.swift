//
//  File.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 03/12/25.
//

import Foundation

protocol NetworkServiceable {
    func fetch<T: Decodable>(url: URL) async throws -> T
}

struct NetworkService: NetworkServiceable {
    func fetch<T: Decodable>(url: URL) async throws -> T {
        let (data, _) = try await URLSession.shared.data(from: url)
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw APIError.decodingFailed
        }
    }
}
