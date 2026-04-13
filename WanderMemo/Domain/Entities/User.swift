/// User.swift
/// Defines the `User` domain entity used across the WanderMemo app.
///
/// The `User` model is `Codable` for easy encoding/decoding when communicating with APIs
/// or persisting locally. It includes basic profile information and a role.
//

//  User.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

/// A domain entity representing an authenticated user.
///
/// Conforms to `Codable` for serialization. Optional properties default to sensible values.
struct User: Codable {
	
	/// The unique identifier for the user as provided by the backend.
	var _id: String
	
	/// The user's given name.
	var firstName: String
	
	/// The user's family name.
	var lastName: String
	
	/// The user's email address, typically used as the login identifier.
	var email: String
	
	/// Optional URL string to the user's profile image.
	var profileImage: String? = nil
	
	/// The user's role within the system. Defaults to `.user`.
	var role: Role = .user
	
}

/// Preview helpers for SwiftUI and development-time fixtures.
extension User {

	/// A sample `User` instance for previews and tests.
	static let previewUser: User = .init(
		_id: "1",
		firstName: "John",
		lastName: "Snow",
		email: "john@snow.com",
		profileImage: "https://avatars.githubusercontent.com/u/30103494?s=460&u=0444444444444444444444444444444444444444&v=4",
		role: .user
	)
	
}
