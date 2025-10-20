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
        var completedSessionsIndexes = Set<Int>()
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
            case let .completedSessionIndexes(indexes):
                state.completedSessionsIndexes = indexes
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
            }
            
            return .none
        }
    }
}