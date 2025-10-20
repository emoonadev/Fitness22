//
//  ContentView.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import SwiftUI
import ComposableArchitecture

struct AppView: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MyPlanView(
                store: Store(initialState: MyPlanFeature.State()) {
                    MyPlanFeature()
                } withDependencies: {
                    $0.sessionManager = MockSessionManager()
                }
            )
            .tabItem {
                Image(selectedTab == 0 ? .tabBarMyplanSelected : .tabBarMyplanSelected)
                Text("My Plan")
            }
            .tag(0)
            
            Text("Library")
                .tabItem {
                    Image(selectedTab == 1 ? .tabBarLibrarySelected : .tabBarLibrarySelected)
                    Text("Library")
                }
                .tag(1)
            
            Text("Milestones")
                .tabItem {
                    Image(selectedTab == 2 ? .tabBarAchievementsSelected : .tabBarAchievementsSelected)
                    Text("Milestones")
                }
                .tag(2)
            
            Text("More")
                .tabItem {
                    Image(selectedTab == 3 ? .tabBarMoreSelected : .tabBarMoreSelected)
                    Text("More")
                }
                .tag(3)
        }
    }
    
}

#Preview {
    AppView()
}
