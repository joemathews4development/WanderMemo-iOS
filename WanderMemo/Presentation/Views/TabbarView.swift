//
//  HomeView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import SwiftUI

struct TabbarView: View {
	
	/// The environment variable for accessing the router.
	@Environment(Router.self) var router
	
	let user: User
	
	var body: some View {
		TabView {
			Tab("Home", systemImage: "house.fill") {
				HomeView(viewModel: DependencyContainer.shared.makeHomeViewModel(user: user))
			}
			Tab("Feeds", systemImage: "book.pages.fill") {
				Text("Feeds")
			}
			Tab("AI Planner", systemImage: "sparkles") {
				Text("AI Trip planner")
			}
			Tab("Users", systemImage: "person.3.sequence.fill") {
				Text("Users")
			}
			Tab("Account", systemImage: "person.crop.circle.fill") {
				Button("Logout") {
					UserDefaultsManager.clearAndLogout()
					router.navigateToLogin()
				}
			}
		}
		.navigationBarBackButtonHidden(true)
	}
	
}

#Preview {
	TabbarView(user: User.previewUser)
}
