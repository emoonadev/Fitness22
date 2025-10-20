//
//  DependencyKeys.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import ComposableArchitecture
import Foundation

// MARK: - Network Manager

extension DependencyValues {
    
    var networkManager: any NetworkManagerService {
        get { self[NetworkManager.self] }
        set { self[NetworkManager.self] = newValue }
    }
    
    var mockNetworkManager: any NetworkManagerService {
        get { self[MockNetworkManager.self] }
        set { self[MockNetworkManager.self] = newValue }
    }
    
}

// MARK: - Session Manager

extension DependencyValues {
    
    var sessionManager: any SessionManagerService {
        get { self[SessionManager.self] }
        set { self[SessionManager.self] = newValue }
    }
    
    var mockSessionManager: any SessionManagerService {
        get { self[MockSessionManager.self] }
        set { self[MockSessionManager.self] = newValue }
    }
    
}
