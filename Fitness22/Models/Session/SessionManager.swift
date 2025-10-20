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
    func getCompletedSessionsIndexes() async throws -> Set<Int>
    func markSessionAsCompleted(at index: Int) async throws
}

struct SessionManager: SessionManagerService {
    @Dependency(\.networkManager) var networkManager
}

// MARK: - CRUD

extension SessionManager {
    
    func loadSessions() async throws -> [Session] {
        // We'll use the mock session manager
        return []
    }
    
    func getCompletedSessionsIndexes() async throws -> Set<Int> {
        []
    }
    
    func markSessionAsCompleted(at index: Int) async throws {
        
    }
    
}

// MARK: - DI Keys

extension SessionManager: DependencyKey {
    static let liveValue: any SessionManagerService = SessionManager()
}
