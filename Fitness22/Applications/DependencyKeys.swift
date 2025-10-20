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
