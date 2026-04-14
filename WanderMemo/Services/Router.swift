/// Router and Route provide a centralized, type-safe navigation system for WanderMemo.
/// Router manages the navigation stack and exposes methods to navigate between screens,
/// while Route defines the possible destinations, supporting hashability and equality
/// for use with SwiftUI's NavigationPath.
//

//
//  Router.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//


import Foundation
import SwiftUI
import Observation

/// A shared navigation coordinator for SwiftUI.
///
/// `Router` owns the app's `NavigationPath` and exposes convenience methods
/// for pushing typed `Route` values. Use `Router.shared` from views to
/// programmatically navigate.
///
/// This type is annotated with `@Observable` so SwiftUI updates when the
/// `path` changes.
@Observable
class Router {
	
	/// Global singleton instance used throughout the app.
	static let shared = Router()
	
	/// Prevents external initialization. Use `Router.shared`.
	private init() {}
	
	/// The current navigation stack for the app's NavigationStack.
	///
	/// Mutating this value triggers navigation changes in SwiftUI.
	var path = NavigationPath()
	
	/// Navigates to the sign-up flow.
	///
	/// Appends `.signUp` and then clears the path to reset any prior history.
	func navigateToSignUp() {
		path.append(Route.signUp)
        // Reset the navigation history after pushing sign-up to avoid back navigation into auth preflow.
		clearPath()
	}
	
	/// Navigates to the login screen.
	func navigateToLogin() {
		path.append(Route.login)
	}
	
	/// Navigates to the main tab bar for the given user.
	/// - Parameter user: The authenticated user that will be injected into the tab bar route.
	func navigateToTabbar(user: User) {
		path.append(Route.tabbar(user: user))
	}
	
	/// Navigates to a specific trip's details screen.
	/// - Parameter tripId: The unique identifier of the trip to display.
	func navigateToTripDetails(tripId: String) {
		path.append(Route.tripDetails(tripId: tripId))
	}
	
	/// Clears the navigation stack, returning to the root.
	func clearPath() {
		path = NavigationPath()
	}
}


	/// Typed destinations for the app's navigation.
	///
	/// `Route` is `Hashable` so it can be stored in a `NavigationPath`. Equality
	/// and hashing are defined to uniquely identify destinations and avoid
	/// accidental duplication in the path.
enum Route: Hashable {
	
	/// Sign-up flow root.
    case signUp
	/// Login screen.
    case login
	/// Main tab bar for an authenticated user.
    case tabbar(user: User)
	/// Trip details screen for a specific trip.
	case tripDetails(tripId: String)

	/// Custom equality to treat routes with the same semantic identity as equal.
	///
	/// - signUp and login are equal to themselves.
	/// - tabbar compares users by their `_id`.
	/// - tripDetails compares by `tripId`.
    static func == (lhs: Route, rhs: Route) -> Bool {
		switch (lhs, rhs) {
			case (.signUp, .signUp): return true
			case (.login, .login): return true
			case (.tabbar(let lhsUser), .tabbar(let rhsUser)):
				return lhsUser._id == rhsUser._id
			case (.tripDetails(let lhsTripId), .tripDetails(let rhsTripId)):
				return lhsTripId == rhsTripId
			default: return false
		}
    }

	/// Custom hashing aligned with `==` to ensure stable identity for each route kind.
	/// Distinct seeds are used per case, then associated values (like user `_id` or `tripId`) are combined.
    func hash(into hasher: inout Hasher) {
		switch self {
			case .signUp:
				hasher.combine(0)
			case .login:
				hasher.combine(1)
			case .tabbar(let user):
				hasher.combine(2)
				hasher.combine(user._id)
			case .tripDetails(tripId: let tripId):
				hasher.combine(3)
				hasher.combine(tripId)
		}
    }
	
}

