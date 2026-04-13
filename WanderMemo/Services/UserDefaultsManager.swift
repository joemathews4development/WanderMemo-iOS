//
//  UserDefaultsManager.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Foundation

enum UserDefaultsManager {
	
	static let tokenKey = "token"
	
	static let isLoggedInKey = "isLoggedIn"
	
	static let userKey = "user"

	static func setToken(_ token: String) {
		UserDefaults.standard.set(token, forKey: Self.tokenKey)
	}
	
	static func setUser(_ user: User) {
		do {
			let data = try JSONEncoder().encode(user)
			UserDefaults.standard.set(data, forKey: "user")
		} catch {
			print("Failed to save user:", error)
		}
	}
	
	static func setIsLoggedIn(_ isLoggedIn: Bool) {
		UserDefaults.standard.set(isLoggedIn, forKey: Self.isLoggedInKey)
	}
	
	static func clear() {
		UserDefaults.standard.removeObject(forKey: Self.tokenKey)
		UserDefaults.standard.removeObject(forKey: Self.userKey)
		UserDefaults.standard.removeObject(forKey: Self.isLoggedInKey)
	}
	
	static func clearAndLogout() {
		clear()
		// NotificationCenter.default.post(name: .userDidLogout, object: nil)
	}
	
	static func clearToken() {
		UserDefaults.standard.removeObject(forKey: Self.tokenKey)
	}
	
	static func clearUser() {
		UserDefaults.standard.removeObject(forKey: Self.userKey)
	}
	
	static func clearLoggedIn() {
		UserDefaults.standard.removeObject(forKey: Self.isLoggedInKey)
	}
	
	static func getToken() -> String? {
		UserDefaults.standard.string(forKey: Self.tokenKey)
	}
	
	static func getUser() -> User? {
		guard let data = UserDefaults.standard.data(forKey: "user") else {
			return nil
		}
		do {
			return try JSONDecoder().decode(User.self, from: data)
		} catch {
			print("Failed to decode user:", error)
			return nil
		}
	}
	
	static func isLoggedIn() -> Bool {
		UserDefaults.standard.bool(forKey: Self.isLoggedInKey)
	}
	
}
