//
//  ContentView.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 7/9/25.

import SwiftUI


struct ContentView: View {
    
//    @EnvironmentObject var appState: AppState
    @StateObject private var nav = NavigationManager.shared

    var body: some View {
        NavigationStack(path: $nav.path) {
            LoginView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                        case .login:
                            LoginView()
                        case .register:
                            RegisterView()
                        case .home:
                            HomeView()
                    }
                }
        }
    }
}




#Preview {
    ContentView()
}
