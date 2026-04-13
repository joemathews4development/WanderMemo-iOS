//
//  SignupViewModel.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import Foundation
import Observation

extension SignupView {
	
	@Observable
	class ViewModel {
		
		var firstName: String = ""
		
		var lastName: String = ""
		
		var email: String = ""
		
		var password: String = ""
		
		var confirmPassword: String = ""
		
		var isLoading: Bool = false
		
		var onSuccess: ((String) -> Void)?
		
		var onFailure: ((String) -> Void)?
		
		private let signupUseCase: SignupUseCase
		
		init(signupUseCase: SignupUseCase) {
			self.signupUseCase = signupUseCase
		}
		
		func handleSignUp() {
			isLoading = true
			Task {
				defer { isLoading = false }
				do {
					try await signupUseCase.execute(firstName: firstName, lastName: lastName, email: email, password: password)
					await MainActor.run {
						onSuccess?("Successfully signed up")
					}
				} catch {
					print(error)
					await MainActor.run {
						onFailure?("Failed to sign up \(error.localizedDescription)")
					}
				}
			}
		}
		
	}
	
}
