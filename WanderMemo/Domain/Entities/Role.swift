//
//  Role.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

/// Represents the different roles a user can have within the app.
///
/// `Role` is used to define access levels and permissions for users.
/// It conforms to `String` and `Codable` to support easy persistence
/// and decoding from APIs or local JSON data.
///
/// The raw values are lowercase strings typically used for backend communication.
/// Enum defining supported user roles.
///
/// Each role determines the level of access and features available to a user.
enum Role: String, Codable {
	
	/// A standard user with basic access permissions
	case user = "user"
	
	/// An administrator with elevated privileges and management capabilities
	case admin = "admin"
	
	/// A premium user with access to additional paid features
	case premium = "premium"
	
}
