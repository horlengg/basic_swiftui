//
//  LearnSwiftUIApp.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 7/9/25.
//

import SwiftUI

//class AppState: ObservableObject {
//    @Published var isAuthenticated: Bool = false
//    
//    func setAuthentication(_ value: Bool, animation: Animation = .easeInOut) {
//            withAnimation(animation) {
//                isAuthenticated = value
//            }
//        }
//}

@main
struct LearnSwiftUIApp: App {
    
//    @StateObject var appState = AppState()
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
//                .environmentObject(appState)
        }
    }
}
