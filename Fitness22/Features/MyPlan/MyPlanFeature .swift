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
        
    struct AlertItem: Identifiable, Equatable {
        let id = UUID()
        let title: String
        let message: String
    }
    
    @ObservableState
    struct State: Equatable {
        var sessions: [Session] = []
        var completedSessionsIndexes = Set<Int>()
        var isSessionsLoaded = false
        var isCompletedSessionsLoaded = false
        var scrollToSessionIndex: Int? = nil
        var alertItem: AlertItem? = nil
    }
        
    enum Action {
        case onAppear
        case loadSessions
        case loadCompletedSessions
        case completedSessionIndexes(Set<Int>)
        case sessionsLoaded([Session])
        case displayErrorMSG(String)
        case sessionsDidMarkAsCompleted(Int)
        case sessionDidTap(Int)
        case scrollCompleted
    }
    
    // MARK: Dependencies
    
    @Dependency(\.sessionManager) var sessionManager
        
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                return .merge(
                    .send(.loadSessions),
                    .send(.loadCompletedSessions)
                )
            case .loadCompletedSessions:
                return .run { send in
                    do {
                        await send(.completedSessionIndexes(try await sessionManager.getCompletedSessionsIndexes()))
                    } catch {
                        await send(.displayErrorMSG(error.localizedDescription))
                    }
                }
            case .loadSessions:
                return .run { send in
                    do {
                        let sessions = try await sessionManager.loadSessions()
                        await send(.sessionsLoaded(sessions))
                    } catch {
                        await send(.displayErrorMSG(error.localizedDescription))
                    }
                }
            case let .sessionsLoaded(sessions):
                state.sessions = sessions
                state.isSessionsLoaded = true
                return checkIfShouldScrollToNext(state: &state)
            case let .completedSessionIndexes(indexes):
                state.completedSessionsIndexes = indexes
                state.isCompletedSessionsLoaded = true
                return checkIfShouldScrollToNext(state: &state)
            case .displayErrorMSG(_):
                // Display error
                break
            case let .sessionDidTap(index):
                return .run { send in
                    do {
                        try await sessionManager.markSessionAsCompleted(at: index)
                        await send(.sessionsDidMarkAsCompleted(index))
                    } catch {
                        await send(.displayErrorMSG(error.localizedDescription))
                    }
                }
            case let .sessionsDidMarkAsCompleted(index):
                state.completedSessionsIndexes.insert(index)
                state.alertItem = AlertItem(
                    title: "Session Completed!",
                    message: "Great job! You've completed this session."
                )
            case .scrollCompleted:
                state.scrollToSessionIndex = nil
            }
            
            return .none
        }
    }
    
}

// MARK: - Helper methods

private extension MyPlanFeature {
    
    func checkIfShouldScrollToNext(state: inout State) -> Effect<Action> {
        if state.isSessionsLoaded, state.isCompletedSessionsLoaded {
            let nextIncompleteSessionIndex = state.sessions.indices.first { !state.completedSessionsIndexes.contains($0) }
            state.scrollToSessionIndex = nextIncompleteSessionIndex
        }
        
        return .none
    }
    
}
