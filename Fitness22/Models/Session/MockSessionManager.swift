//
//  SessionManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

struct MockSessionManager: SessionManagerService {
    @Dependency(\.mockNetworkManager) var networkManager

    func loadSessions() async throws -> [Session] {
        let sessions: SessionsRes? = try await networkManager.perform(.getSessions)
        return sessions?.array ?? []
    }
}

extension MockSessionManager: DependencyKey {
    static let liveValue: any SessionManagerService = MockSessionManager()
}
