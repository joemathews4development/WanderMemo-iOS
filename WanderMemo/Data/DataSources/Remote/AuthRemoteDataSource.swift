//
//  AuthRemoteDataSource.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

import Foundation

/// A remote data source responsible for performing authentication-related
/// network requests.
///
/// Conforming types should translate domain DTOs into HTTP requests using the
/// app's networking layer and return domain models.
protocol AuthRemoteDataSource {
	
	/// Sends a sign-up request to create a new user account.
	///
	/// - Parameter dto: The payload containing the user's name, email, and password.
	/// - Throws: An error if the network request fails or the server returns an error.
	func signup(_ dto: SignupDTO) async throws
	
	/// Sends a login request to authenticate an existing user.
	///
	/// - Parameter dto: The payload containing the user's email and password.
	/// - Returns: The authenticated `User` on success.
	/// - Throws: An error if authentication fails or the request cannot be completed.
	func login(_ dto: LoginDTO) async throws -> User
	
}

/// Default implementation of `AuthRemoteDataSource` backed by `APIManager`.
///
/// This implementation forwards requests to `APIManager.shared`, handles basic
/// response mapping, and stores the received token in `UserDefaultsManager`
/// during login.
final class AuthRemoteDataSourceImpl: AuthRemoteDataSource {
	
	/// Forwards the sign-up request to the API.
	///
	/// - Parameter dto: The sign-up payload.
	/// - Throws: Any error produced by the underlying networking layer.
	func signup(_ dto: SignupDTO) async throws {
		try await APIManager.shared.sendData(from: .signup, with: dto)
	}
	
	/// Logs in the user via the API and persists the received token.
	///
	/// - Parameter dto: The login payload.
	/// - Returns: The authenticated `User` extracted from the response.
	/// - Throws: Any error produced by the underlying networking layer or decoding.
	func login(_ dto: LoginDTO) async throws -> User {
		let response: LoginResponseDTO = try await APIManager.shared.sendData(from: .login, with: dto)
		UserDefaultsManager.setToken(response.token)
		return response.user
	}
	
}
