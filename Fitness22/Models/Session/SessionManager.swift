//
//  SessionManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

protocol SessionManagerService {
    func loadSessions() async throws -> [Session]
}

struct SessionManager: SessionManagerService {
    @Dependency(\.networkManager) var networkManager

    func loadSessions() async throws -> [Session] {
        // We'll use the mock session manager
        return []
    }
}

extension SessionManager: DependencyKey {
    static let liveValue: any SessionManagerService = SessionManager()
}
