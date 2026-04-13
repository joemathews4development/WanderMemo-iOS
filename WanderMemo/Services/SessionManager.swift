//
//  SessionManager.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Observation

@Observable
class SessionManager {
	
	var user: User?
	
	func loadUser() {
		if UserDefaultsManager.isLoggedIn(),
		   let user = UserDefaultsManager.getUser() {
			self.user = user
		}
	}
	
}
