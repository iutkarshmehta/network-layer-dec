//
//  ContentViewModel.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 02/12/25.
//

import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published var viewState: ViewState = .loading
    private let repository: UserRepository
    
    enum ViewState {
        case loading
        case success([User])
        case error
    }
    
    init(repository: UserRepository = UserRepository()) {
        self.repository = repository
    }
    @MainActor
    func loadData() async {
        viewState = .loading
        
        do {
            let decodedUsers = try await repository.fetchUsers()
            viewState = .success(decodedUsers)
        } catch {
            print("Something went wrong: \(error)")
            viewState = .error
        }
    }
}

// MARK: - User
struct User: Codable, Identifiable {
    let userId, id: Int
    let title, body: String
}
