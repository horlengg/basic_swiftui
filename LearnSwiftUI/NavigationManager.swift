//
//  NavigationManager.swift
//  LearnSwiftUI
//
//  Created by ly.houleng on 14/9/25.
//

import SwiftUI


enum Route: Hashable {
    case login
    case register
    case home
}



class NavigationManager: ObservableObject {
    static let shared = NavigationManager()
    private init() {}
    
    @Published private(set) var routes: [Route] = []
    @Published var path = NavigationPath()
    
    private func syncPath() {
        path = NavigationPath()
        for route in routes {
            path.append(route)
        }
    }
    
    func push(_ route: Route) {
        routes.append(route)
        syncPath()
    }
    
    func pop() {
        if !routes.isEmpty {
            routes.removeLast()
            syncPath()
        }
    }
    
    func popToRoot() {
        routes.removeAll()
        syncPath()
    }
    
    /// Clears the stack and pushes a new route
    func pushAndReplace(_ route: Route) {
        routes = [route]
        syncPath()
    }
    
    /// Removes everything until the given route is found (keeps that route)
    func removeUntil(_ target: Route) {
        if let index = routes.firstIndex(of: target) {
            routes = Array(routes[...index])
            syncPath()
        }
    }
    
    /// Replace only the top route
    func replaceTop(with route: Route) {
        if !routes.isEmpty {
            routes.removeLast()
        }
        routes.append(route)
        syncPath()
    }
    
    /// Remove all route before push
    func removeAllAndPush(_ route: Route) {
        // Step 1: pop everything
        if !routes.isEmpty {
            routes.removeAll()
            syncPath()
        }
    }

}
