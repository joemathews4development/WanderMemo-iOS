//
//  Signup.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

import Foundation

/// A use case that encapsulates the domain logic required to register a new user.
///
/// Conforming types validate input and delegate to a repository or service to
/// create a new account, keeping presentation layers decoupled from data sources.
protocol SignupUseCase {
	
	/// Attempts to create a new user account with the provided details.
	///
	/// Implementations should validate the inputs and then perform the signup
	/// via an underlying repository or service.
	///
	/// - Parameters:
	///   - firstName: The user's given name.
	///   - lastName: The user's family name.
	///   - email: The user's email address; expected to be non-empty and validly formatted.
	///   - password: The user's password; may be subject to strength requirements.
	/// - Throws: A validation error or any error propagated from the repository layer.
	/// - Important: This function is asynchronous and must be awaited.
	func execute(firstName: String, lastName: String, email: String, password: String) async throws
	
}

/// Default implementation of `SignupUseCase` that validates input and delegates
/// signup to an `AuthRepository`.
///
/// This class centralizes validation rules (non-empty fields, email format, and
/// password strength) and separates domain logic from data access concerns.
final class DefaultSignupUseCase: SignupUseCase {
	
	/// The authentication repository responsible for executing the signup request.
	private let repository: AuthRepository
	
	/// Creates a new instance with the specified authentication repository.
	///
	/// - Parameter repository: The repository used to perform signup operations.
	init(repository: AuthRepository) {
		self.repository = repository
	}
	
	/// Validates the provided user details and delegates account creation to the repository.
	///
	/// - Parameters:
	///   - firstName: The user's given name.
	///   - lastName: The user's family name.
	///   - email: The user's email address.
	///   - password: The user's chosen password.
	/// - Throws: `SignupValidationError` for validation failures or any error thrown by the repository.
	/// - Important: This function is asynchronous and must be awaited.
	func execute(firstName: String, lastName: String, email: String, password: String) async throws {
		try validate(firstName: firstName, lastName: lastName, email: email, password: password)
		try await repository.signup(firstName: firstName, lastName: lastName, email: email, password: password)
	}
	
	/// Performs synchronous validation of signup inputs.
	///
	/// - Parameters:
	///   - firstName: Must be non-empty.
	///   - lastName: Must be non-empty.
	///   - email: Must be non-empty and match expected email formatting.
	///   - password: Must be non-empty and meet strength requirements.
	/// - Throws: A `SignupValidationError` indicating the reason for validation failure.
	func validate(firstName: String, lastName: String, email: String, password: String) throws {
		if (firstName.isEmpty || lastName.isEmpty || email.isEmpty || password.isEmpty) {
			throw SignupValidationError.emptyField
		}
		if !email.isValidEmail() {
			throw SignupValidationError.invalidEmail
		}
		if !password.isValidPassword() {
			throw SignupValidationError.invalidPassword
		}
		
	}
	
}

/// Errors that describe why signup input validation failed.
enum SignupValidationError: Error, CustomStringConvertible {
	
	/// One or more required fields were left empty.
	case emptyField
	/// The provided email address is not in a valid format.
	case invalidEmail
	/// The provided password does not meet the required complexity rules.
	case invalidPassword
	
	/// A user-friendly message suitable for presenting validation guidance in the UI.
	var description: String {
		switch self {
			case .emptyField:
				return "Please fill in all fields."
			case .invalidEmail:
				return "Please enter a valid email address."
			case .invalidPassword:
				return "Password must contain at least one uppercase, one lowercase, and one digit, and must be at least 8 characters long."
		}
	}
	
}

/// A test double for `SignupUseCase` that simulates signup without contacting a backend.
final class MockSignupUseCase: SignupUseCase {
	
	/// Simulates a signup call for testing and previews.
	///
	/// - Parameters:
	///   - firstName: Ignored.
	///   - lastName: Ignored.
	///   - email: Ignored.
	///   - password: Ignored.
	/// - Note: This implementation does not throw and simply logs a message.
	func execute(firstName: String, lastName: String, email: String, password: String) async throws {
		print("hi")
	}
	
}
