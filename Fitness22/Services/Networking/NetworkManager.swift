//
//  NetworkManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation

protocol NetworkManagerService {
    func perform<Model: Codable>(_ route: APIRoute) async throws -> ServerResponse<Model>
    
}

final class NetworkManager: NetworkManagerService {
    
    func perform<Model: Codable>(_: APIRoute) async throws -> ServerResponse<Model> {
        // For now, returning a mock response with nil data
        // In a real implementation, this would perform the actual network call
        return ServerResponse<Model>(message: "OK", httpCode: 200, data: nil)
    }
    
}

// MARK: - Mock data

final class MockNetworkManager: NetworkManagerService {
    
    func perform<Model: Codable>(_ route: APIRoute) async throws -> ServerResponse<Model> {
        switch route {
        case .getSession:
            return try await loadSessionsData()
        }
    }
    
}

// MARK: - Private Methods

private extension MockNetworkManager {
    
    func loadSessionsData<Model: Codable>() async throws -> ServerResponse<Model> {
        guard let url = Bundle.main.url(forResource: "sessions", withExtension: "json") else {
            throw NetworkError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        let typedData = try JSONDecoder().decode(Model.self, from: data)

        return ServerResponse<Model>(message: "OK", httpCode: 200, data: typedData)
    }
    
}
