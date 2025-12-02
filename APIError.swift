//
//  APIError.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 03/12/25.
//

enum APIError: Error {
    case requestFailed
    case decodingFailed
    case invalidURL
}

