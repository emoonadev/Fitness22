//
//  NetworkManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

protocol NetworkManagerService {
    func perform<Model: Codable>(_ route: APIRoute) async throws -> ServerResponse<Model>
}

final class NetworkManager: NetworkManagerService {
    
    static let liveValue: any NetworkManagerService = NetworkManager()
    static let testValue: any NetworkManagerService = MockNetworkManager()
    static let previewValue: any NetworkManagerService = MockNetworkManager()
    
    func perform<Model: Codable>(_: APIRoute) async throws -> ServerResponse<Model> {
        // For now, returning a mock response with nil data
        // In a real implementation, this would perform the actual network call
        return ServerResponse<Model>(message: "OK", httpCode: 200, data: nil)
    }
    
}

extension NetworkManager: DependencyKey {
    static let liveValue: any NetworkManagerService = NetworkManager()
    static let testValue: any NetworkManagerService = MockNetworkManager()
    static let previewValue: any NetworkManagerService = MockNetworkManager()
}
