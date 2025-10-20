//
//  NetworkManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

protocol NetworkManagerService {
    func perform<Model: Codable>(_ route: APIRoute) async throws -> Model?
}

final class NetworkManager: NetworkManagerService {
    
    func perform<Model: Codable>(_: APIRoute) async throws -> Model? {
        // For now, returning a mock response with nil data
        // In a real implementation, this would perform the actual network call
        return nil
    }
    
}

extension NetworkManager: DependencyKey {
    static let liveValue: any NetworkManagerService = NetworkManager()
}
