//
//  Router.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//


import Foundation
import SwiftUI
import Observation

@Observable
class Router {
	
	static let shared = Router()
	
	private init() {}
	
	var path = NavigationPath()
	
	func navigateToSignUp() {
		path.append(Route.signUp)
		clearPath()
	}
	
	func navigateToLogin() {
		path.append(Route.login)
	}
	
	func navigateToTabbar(user: User) {
		path.append(Route.tabbar(user: user))
	}
	
	func clearPath() {
		path = NavigationPath()
	}
}


enum Route: Hashable {
    case signUp
    case login
    case tabbar(user: User)

    static func == (lhs: Route, rhs: Route) -> Bool {
        switch (lhs, rhs) {
        case (.signUp, .signUp): return true
        case (.login, .login): return true
        case (.tabbar(let lhsUser), .tabbar(let rhsUser)):
            return lhsUser._id == rhsUser._id
        default: return false
        }
    }

    func hash(into hasher: inout Hasher) {
        switch self {
        case .signUp:
            hasher.combine(0)
        case .login:
            hasher.combine(1)
        case .tabbar(let user):
            hasher.combine(2)
            hasher.combine(user._id)
        }
    }
	
}
