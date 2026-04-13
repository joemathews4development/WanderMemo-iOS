//
//  SignupRepositoryImplementation.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//


/// A concrete implementation of `AuthRepository` that delegates authentication
/// operations to a remote data source.
///
/// `DefaultAuthRepository` constructs the necessary DTOs and forwards calls to
/// an injected `AuthRemoteDataSource`. It provides async APIs for signing up
/// and logging in a user.
///
/// - Note: This repository does not perform local persistence or caching; it
///   simply forwards requests to the remote layer.
final class DefaultAuthRepository: AuthRepository {
	
	/// The remote data source responsible for performing network-backed
	/// authentication operations.
	private let remoteDataSource: AuthRemoteDataSource
	
	/// Creates a repository with the given remote data source.
	///
	/// - Parameter remoteDataSource: The remote data source used to perform
	///   authentication requests.
	init(remoteDataSource: AuthRemoteDataSource) {
		self.remoteDataSource = remoteDataSource
	}
	
	/// Registers a new user account.
	///
	/// This method constructs a `SignupDTO` and forwards the request to the
	/// remote data source.
	///
	/// - Parameters:
	///   - firstName: The user's given name.
	///   - lastName: The user's family name.
	///   - email: The email address used for the new account.
	///   - password: The password to associate with the new account.
	/// - Throws: An error thrown by the remote layer if sign-up fails.
	func signup(firstName: String, lastName: String, email: String, password: String) async throws {
		let signupDTO = SignupDTO(firstName: firstName, lastName: lastName, email: email, password: password)
		try await remoteDataSource.signup(signupDTO)
	}
	
	/// Authenticates an existing user.
	///
	/// This method constructs a `LoginDTO` and forwards the request to the
	/// remote data source.
	///
	/// - Parameters:
	///   - email: The user's email address.
	///   - password: The user's password.
	/// - Returns: The authenticated `User` on success.
	/// - Throws: An error thrown by the remote layer if login fails.
	func login(email: String, password: String) async throws -> User {
		let loginDTO = LoginDTO(email: email, password: password)
		return try await remoteDataSource.login(loginDTO)
	}
	
}
