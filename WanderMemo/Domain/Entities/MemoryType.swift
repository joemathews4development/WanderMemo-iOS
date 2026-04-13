//
//  MemoryType.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

/// Represents the different categories a memory can belong to within the app.
///
/// `MemoryType` is used to classify user-created content such as trips,
/// activities, or personal memories. It conforms to `String` and `Codable`
/// so it can be easily stored and decoded from JSON or other data sources.
///
/// The raw value of each case is a user-friendly string suitable for display.

/// Enum defining all supported memory categories.
///
/// Each case maps to a human-readable string via its raw value.
enum MemoryType: String, Codable {
	
	/// A general personal memory
	case memory = "Memory"
	
	/// An activity or event
	case activity = "Activity"
	
	/// A travel experience or journey
	case trip = "Trip"
	
	/// A memory involving family
	case family = "Family"
	
	/// A review or opinion about a place or experience
	case review = "Review"
	
	/// A food-related memory or experience
	case food = "Food"
	
	/// A sightseeing or tourist attraction memory
	case sightseeing = "Sightseeing"
	
	/// A place where the user stayed (e.g., hotel, accommodation)
	case stay = "Stay"
	
	/// A nature-related memory (e.g., parks, landscapes)
	case nature = "Nature"
	
	/// A fallback category for uncategorized memories
	case other = "Other"
	
}
