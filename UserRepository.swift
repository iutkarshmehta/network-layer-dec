//
//  UserRepository.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 03/12/25.
//

struct UserRepository {
    private let networkService: NetworkService
    
    init(networkService: NetworkService = NetworkService()) {
        self.networkService = networkService
    }
    
    func fetchUsers() async throws -> [User] {
        let url = try Server.jsonPlaceholder.url(.post)
        return try await networkService.fetch(url: url)
    }
}
