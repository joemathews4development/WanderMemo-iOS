//
//  LoginUseCase.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 18.03.26.
//

import Foundation

/// A use case that encapsulates the logic required to authenticate a user.
///
/// Conforming types implement the domain-level operation for logging in,
/// abstracting away the underlying authentication mechanism (e.g., network,
/// local store, etc.). This allows presentation layers to trigger login
/// without depending on concrete data sources.
///
/// - Note: This protocol is `async` and `throws` to support asynchronous
///   authentication flows and to surface both validation and transport errors.
protocol LoginUseCase {
	
	/// Attempts to authenticate a user with the provided credentials.
	///
	/// Implementations should perform any necessary validation and then
	/// delegate to an authentication repository or service. On success,
	/// a fully populated `User` domain model is returned.
	///
	/// - Parameters:
	///   - email: The user's email address. Implementations are expected to
	///     validate this string for proper email formatting and non-emptiness.
	///   - password: The user's password. Implementations may enforce password
	///     policy requirements (e.g., minimum length, character classes).
	///
	/// - Returns: An authenticated `User` instance corresponding to the provided credentials.
	///
	/// - Throws: An error if authentication fails or validation does not pass.
	///   Possible errors include:
	///   - Validation errors (e.g., invalid email or password format).
	///   - Transport or repository errors (e.g., network failures, server-side
	///     authentication errors).
	///
	/// - Important: This function is asynchronous and must be awaited.
	func login(email: String, password: String) async throws -> User
	
}

/// A concrete implementation of the `LoginUseCase` protocol that coordinates
/// user authentication by validating input and delegating to an `AuthRepository`.
///
/// `DefaultLoginUseCase` enforces basic validation rules (non-empty fields,
/// email format, and password strength) before invoking the underlying
/// repository to perform the actual login operation. This separation ensures
/// presentation layers are decoupled from specific data sources and that
/// validation logic is centralized at the domain layer.
///
/// Usage:
/// - Initialize with an `AuthRepository` capable of performing authentication.
/// - Call `login(email:password:)` to validate user input and attempt sign-in.
/// - On success, a fully populated `User` model is returned; otherwise, an
///   error is thrown.
///
/// Validation:
/// - Throws `LoginValidationError.emptyField` if either email or password is empty.
/// - Throws `LoginValidationError.invalidEmail` if the email fails format checks.
/// - Throws `LoginValidationError.invalidPassword` if the password does not meet
///   required complexity rules (at least one uppercase, one lowercase, one digit,
///   and minimum length of 8).
///
/// Concurrency:
/// - The `login(email:password:)` function is `async` and must be awaited.
/// - Errors from the repository (e.g., network failures, server-side errors) are
///   surfaced to the caller.
///
/// Dependencies:
/// - Requires an `AuthRepository` instance to be provided at initialization.
/// - Relies on `String` extension helpers `isValidEmail()` and `isValidPassword()`
///   for validation checks.
///
/// Thread-safety:
/// - Stateless aside from its repository dependency; safe to use across async
///   contexts as long as the provided repository is itself safe for concurrent use.
///
/// Testing:
/// - Prefer injecting a mock or stub implementation of `AuthRepository` to
///   simulate different authentication outcomes and error conditions.
final class DefaultLoginUseCase: LoginUseCase {
	
	/// The authentication repository used to perform the underlying login request.
	private let repository: AuthRepository
	
	/// Creates a new instance with the given authentication repository.
	///
	/// - Parameter repository: The repository responsible for executing authentication requests.
	init(repository: AuthRepository) {
		self.repository = repository
	}
	
	/// Validates the provided credentials and delegates the login to the repository.
	///
	/// - Parameters:
	///   - email: The user's email address.
	///   - password: The user's password.
	/// - Returns: An authenticated `User` if validation passes and the repository authenticates successfully.
	/// - Throws: `LoginValidationError` for validation failures or any error propagated by the repository.
	/// - Important: This function is asynchronous and must be awaited.
	func login(email: String, password: String) async throws -> User {
		try validate(email: email, password: password)
		return try await repository.login(email: email, password: password)
	}
	
	/// Performs synchronous validation on email and password.
	///
	/// - Parameters:
	///   - email: The email to validate for non-emptiness and format.
	///   - password: The password to validate for non-emptiness and strength.
	/// - Throws: A `LoginValidationError` describing the first validation failure encountered.
	func validate(email: String, password: String) throws {
		if (email.isEmpty || password.isEmpty) {
			throw LoginValidationError.emptyField
		}
		if !email.isValidEmail() {
			throw LoginValidationError.invalidEmail
		}
		if !password.isValidPassword() {
			throw LoginValidationError.invalidPassword
		}
	}
	
}

/// Errors thrown when login input fails validation.
enum LoginValidationError: Error, CustomStringConvertible {
	
	/// One or more required fields were left empty.
	case emptyField
	/// The provided email does not match expected formatting.
	case invalidEmail
	/// The provided password does not meet the required complexity rules.
	case invalidPassword
	
	/// A user-facing description suitable for displaying validation guidance.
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

/// A test double for `LoginUseCase` that returns a fixed preview user without performing real authentication.
final class MockLoginUseCase: LoginUseCase {
	
	/// Immediately returns a preview `User` for testing and UI previews.
	///
	/// - Parameters:
	///   - email: Ignored.
	///   - password: Ignored.
	/// - Returns: `User.previewUser`.
	func login(email: String, password: String) async throws -> User {
		return User.previewUser
	}
	
}
