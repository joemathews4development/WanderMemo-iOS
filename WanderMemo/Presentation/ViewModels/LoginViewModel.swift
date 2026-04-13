//
//  LloginViewModel.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 18.03.26.
//

import Observation
import Foundation

@Observable
final class LoginViewModel {
	
	var email: String = ""
	
	var password: String = ""
	
	private let useCase: LoginUseCase
	
	var isLoading: Bool = false
	
	var onSuccess: ((User, String) -> Void)?
	
	var onFailure: ((String) -> Void)?
	
	init(useCase: LoginUseCase) {
		self.useCase = useCase
	}
	
	func login() {
		isLoading = true
		Task {
			defer { isLoading = false }
			do {
				let user = try await useCase.login(email: email, password: password)
				UserDefaultsManager.setIsLoggedIn(true)
				UserDefaultsManager.setUser(user)
				await MainActor.run {
					onSuccess?(user, "Successfully logged in")
				}
			} catch {
				print(error)
				var errorMessage = "Failed to log in: "
				if let loginError = error as? LoginValidationError {
					errorMessage += loginError.description
				} else {
					errorMessage += error.localizedDescription
				}
				await MainActor.run {
					onFailure?(errorMessage)
				}
			}
		}
	}
	
}
