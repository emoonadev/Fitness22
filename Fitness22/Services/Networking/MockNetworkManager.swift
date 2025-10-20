//
//  MockNetworkManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation

final class MockNetworkManager: NetworkManagerService {
    
    func perform<Model: Codable>(_ route: APIRoute) async throws -> ServerResponse<Model> {
        switch route {
            case .getSession:
                try await loadSessionsData()
        }
    }
    
}

// MARK: - Helper methods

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

