//
//  SessionManager.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

class MockSessionManager: SessionManagerService {
    @Dependency(\.mockNetworkManager) var networkManager
    
    @LocalStorage(key: "completedCourses", defaultValue: [])
    var completedCourses: Set<Int>
}

// MARK: - CRUD
extension MockSessionManager {
    
    func loadSessions() async throws -> [Session] {
        let sessions: SessionsRes? = try await networkManager.perform(.getSessions)
        return sessions?.array ?? []
    }
    
    func getCompletedSessionsIndexes() async throws -> Set<Int> {
        completedCourses
    }
    
    func markSessionAsCompleted(at index: Int) async throws {
        completedCourses.insert(index)
    }
    
}

// MARK: - DI Key

extension MockSessionManager: DependencyKey {
    static let liveValue: any SessionManagerService = MockSessionManager()
}
