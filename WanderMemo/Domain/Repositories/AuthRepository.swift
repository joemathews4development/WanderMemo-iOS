/// AuthRepository.swift
/// Defines the authentication repository abstraction for the WanderMemo domain.
///
/// Conforming types implement user authentication operations such as sign up and login,
/// typically by delegating to a remote API or local auth provider. The protocol is async/await
/// friendly and throws to surface recoverable errors to the caller.
//

//  AuthRepository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

/// Abstraction for performing user authentication operations.
///
/// Provide a concrete implementation to integrate with your chosen backend or auth service.
/// Methods are asynchronous and may throw errors that the caller should handle appropriately.
protocol AuthRepository {
	
	/// Registers a new user account.
	/// - Parameters:
	///   - firstName: The user's given name.
	///   - lastName: The user's family name.
	///   - email: The user's email address used as the login identifier.
	///   - password: The user's chosen password.
	/// - Throws: An error if sign up fails (e.g., validation, network, or server-side errors).
	func signup(firstName: String, lastName: String, email: String, password: String) async throws
	
	/// Authenticates a user and returns the authenticated `User`.
	/// - Parameters:
	///   - email: The user's email address.
	///   - password: The user's password.
	/// - Returns: The authenticated `User` on success.
	/// - Throws: An error if authentication fails (e.g., invalid credentials or connectivity issues).
	func login(email: String, password: String) async throws -> User
	
}
