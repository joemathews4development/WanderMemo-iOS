//
//  View+Extensions.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import Foundation
import SwiftUI

/**
 A router-aware `ViewModifier` that embeds content in a `NavigationStack`  and wires up type-safe destinations.
 */
struct RouterViewModifier: ViewModifier {
	
	/// The shared router instance that manages navigation paths.
	@State private var router = Router.shared
	
	/// Resolves a destination view for the given `Route`.
	///
	/// - Parameter route: The route to navigate to.
	/// - Returns: A type-erased view for the destination, with the router injected.
	private func routeView(for route: Route) -> some View {
		Group {
			switch route {
				case .signUp:
					SignupView(viewModel: DependencyContainer.shared.makeSignUpViewModel())
				case .login:
					LoginView(viewModel: DependencyContainer.shared.makeLoginViewModel())
				case .tabbar(let user):
					TabbarView(user: user)
				case .tripDetails(let tripId):
					TripDetailsView(viewModel: DependencyContainer.shared.makeTripDetailsViewModel(for: tripId))
			}
		}
		.environment(router)
	}
	
	/// Wraps the provided content in a `NavigationStack` and sets up destinations.
	///
	/// - Parameter content: The view content to modify.
	/// - Returns: A view configured with navigation and router environment.
	func body(content: Content) -> some View {
		NavigationStack(path: $router.path) {
			content
				.environment(router)
				.navigationDestination(for: Route.self) { route in
					routeView(for: route)
				}
		}
	}
	
}

/// Overlays a blocking loader when `isLoading` is true.
///
/// Displays the given text below the loader while preserving the underlying content.
struct LoaderModifier: ViewModifier {
	
	/// Whether the loader overlay should be visible.
	let isLoading: Bool
	/// The message displayed alongside the loader.
	let text: String
	
	/// Stacks the loader over the content when active.
	///
	/// - Parameter content: The view content to modify.
	/// - Returns: A view that conditionally overlays a loader.
	func body(content: Content) -> some View {
		ZStack {
			content
			if isLoading {
				Loader(text: text)
			}
		}
	}
	
}


/// Convenience helpers for applying common app-wide view modifiers.
extension View {
	
	/// Embeds the view in a router-enabled navigation context.
	///
	/// - Returns: A view wrapped with `RouterViewModifier`.
	func withRouter() -> some View {
		self.modifier(RouterViewModifier())
	}
	
	/// Overlays a loader when the provided flag is true.
	///
	/// - Parameters:
	///   - isLoading: Controls the loader's visibility.
	///   - text: The message shown with the loader. Defaults to "Loading...".
	/// - Returns: A view wrapped with `LoaderModifier`.
	func loading(_ isLoading: Bool, text: String = "Loading...") -> some View {
		self.modifier(LoaderModifier(isLoading: isLoading, text: text))
	}
	
}
