//
//  ContentView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import SwiftUI

struct ContentView: View {
	
	@Environment(SessionManager.self) var session
	
    var body: some View {
		Group {
			if let user = session.user {
				TabbarView(user: user)
			} else {
				LoginView(viewModel: DependencyContainer.shared.makeLoginViewModel())
			}
		}
		.onAppear() {
			self.session.loadUser()
		}
		.navigationBarTitle("WanderMemo")
    }
}

#Preview {
    ContentView()
}
