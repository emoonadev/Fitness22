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
        
    @ObservableState
    struct State: Equatable {
        var sessions: [Session] = []
        var selectedSessionIndex: Int?
    }
        
    enum Action {
        case onAppear
        case loadSessions
        case sessionsLoaded([Session])
        case sessionLoadingFailed(String)
        case sessionTapped(Int)
    }
    
    // MARK: Dependencies
    
    @Dependency(\.sessionManager) var sessionManager
        
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                return .send(.loadSessions)
            case .loadSessions:
                return .run { send in
                    do {
                        let sessions = try await sessionManager.loadSessions()
                        await send(.sessionsLoaded(sessions))
                    } catch {
                        await send(.sessionLoadingFailed(error.localizedDescription))
                    }
                }
            case let .sessionsLoaded(sessions):
                state.sessions = sessions
            case let .sessionLoadingFailed(_):
                // Display error
                break
            case let .sessionTapped(index):
                state.selectedSessionIndex = index
                // TODO: Navigate to session detail or start session
            }
            
            return .none
        }
    }
}
