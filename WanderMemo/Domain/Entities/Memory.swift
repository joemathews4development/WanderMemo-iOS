/// Memory.swift
/// Defines the `Memory` domain entity representing a captured travel moment.
///
/// The `Memory` model is `Codable` and `Identifiable`, and holds metadata such as title,
/// caption, associated city, media references, type, date, cost, visibility, and ownership.
//

//  Memory.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import Foundation

/// A domain entity describing a single travel memory or post within a trip.
///
/// Conforms to `Identifiable` for SwiftUI list usage and `Codable` for serialization.
struct Memory: Identifiable, Codable {
	
	/// The unique identifier for the memory.
	var id: String
	
	/// A short, descriptive title for the memory.
	var title: String
	
	/// Additional descriptive text or notes about the memory.
	var caption: String
	
	/// The city where this memory was captured.
	var city: City
	
	/// A collection of media resource identifiers or URLs associated with the memory.
	var medias: [String]
	
	/// The type/category of the memory (e.g., photo, video, note).
	var type: MemoryType
	
	/// The date the memory was created or occurred.
	var date: Date
	
	/// The cost associated with this memory, as a string (e.g., formatted currency).
	var cost: String
	
	/// The visibility level controlling who can see this memory.
	var visibility: Visibility
	
	/// The identifier of the user who created/owns this memory.
	var user: String
	
	/// The identifier of the trip to which this memory belongs.
	var trip: String
	
	/// Maps coding keys to match the backend API fields.
	enum CodingKeys: String, CodingKey {
		case id = "_id"
		case title, caption, city, medias, type, date, cost, visibility, user, trip
	}
	
}

extension Memory {
	
	static let previewMemory1: Memory = .init(
		id: "1",
		title: "Beach Day",
		caption: "A sunny day at the beach with friends.",
		city: .preview1,
		medias: ["media1", "media2"],
		type: .activity,
		date: Date(),
		cost: "$10",
		visibility: .publicOnly,
		user: "1",
		trip: "1"
	)
	
	static let previewMemory2: Memory = .init(
		id: "2",
		title: "City Tour",
		caption: "Exploring the city's hidden gems.",
		city: .preview1,
		medias: ["media3"],
		type: .activity,
		date: Date(),
		cost: "$0",
		visibility: .publicOnly,
		user: "1",
		trip: "1"
	)
	
}
