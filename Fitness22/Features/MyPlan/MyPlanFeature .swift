//
//  MyPlanFeature .swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation
import ComposableArchitecture

@Reducer
struct MyPlanFeature {
    
    // MARK: - State
    
    @ObservableState
    struct State: Equatable {
        var sessions: [Session] = []
        var isLoading = false
        var error: String?
        var selectedSessionIndex: Int?
    }
    
    // MARK: - Action
    
    enum Action {
        case onAppear
        case loadSessions
        case sessionsLoaded([Session])
        case sessionLoadingFailed(String)
        case sessionTapped(Int)
        case clearError
    }
    
    // MARK: - Dependencies
    
    @Dependency(\.sessionManager) var sessionManager
    
    // MARK: - Body
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                return .send(.loadSessions)
                
            case .loadSessions:
                state.isLoading = true
                state.error = nil
                
                return .run { send in
                    do {
                        let sessions = try await sessionManager.loadSessions()
                        await send(.sessionsLoaded(sessions))
                    } catch {
                        await send(.sessionLoadingFailed(error.localizedDescription))
                    }
                }
                
            case let .sessionsLoaded(sessions):
                state.isLoading = false
                state.sessions = sessions
                return .none
                
            case let .sessionLoadingFailed(errorMessage):
                state.isLoading = false
                state.error = errorMessage
                return .none
                
            case let .sessionTapped(index):
                state.selectedSessionIndex = index
                // TODO: Navigate to session detail or start session
                return .none
                
            case .clearError:
                state.error = nil
                return .none
            }
        }
    }
}
