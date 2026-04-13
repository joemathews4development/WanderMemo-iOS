//
//  Visibility.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

/// Represents the visibility level of a memory or content item.
///
/// `Visibility` determines who can view a specific piece of content
/// within the app (e.g., public, private, or limited to followers).
/// It conforms to `String` and `Codable` for easy storage and decoding.
///
/// The raw values are user-facing strings used for display purposes.
/// Enum defining all supported visibility levels.
///
/// Each case controls access to content for different audiences.
enum Visibility: String, Codable {
	
	/// Visible to everyone
	case publicOnly = "Public"
	
	/// Visible only to the owner
	case privateOnly = "Private"
	
	/// Visible only to users who follow the owner
	case followers = "Followers"
	
}
