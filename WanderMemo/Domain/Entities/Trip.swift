/// Trip.swift
/// Defines the `Trip` domain entity representing a user's travel plan.
///
/// The `Trip` model is `Codable` and `Identifiable`. It includes metadata such as title,
/// description, visited cities, date range, total cost, and the owning user ID.
//

//  Trip.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import Foundation

/// A domain entity describing a travel itinerary or plan.
///
/// Conforms to `Codable` for serialization and `Identifiable` for SwiftUI list usage.
struct Trip: Codable, Identifiable {
	
	/// The unique identifier for the trip (mapped from the backend's `_id`).
	var id: String
	
	/// The human-readable title of the trip.
	var title: String
	
	/// A short description of the trip.
	var description: String
	
	/// The list of cities included in this trip.
	var cities: [City] = []
	
	/// The start date of the trip.
	var startDate: Date
	
	/// The end date of the trip.
	var endDate: Date
	
	/// The total cost for the trip as a string (e.g., formatted currency).
	var cost: String
	
	/// The identifier of the user who owns this trip.
	var user: String
	
	/// Maps coding keys to match the backend API fields.
	enum CodingKeys: String, CodingKey {
		case id = "_id"
		case title, description, cities, startDate, endDate, cost, user
	}
	
}


/// Preview fixtures for SwiftUI and development-time testing.
extension Trip {
	
	/// A sample trip for previews (variant 1).
	static let previewTrip1 = Trip(
		id: "1",
		title: "Trip 1",
		description: "A nice trip",
		cities: [City.preview1, City.preview2],
		startDate: Date(),
		endDate: Date(),
		cost: "1000",
		user: "1"
	)
	
	/// A sample trip for previews (variant 2).
	static let previewTrip2 = Trip(
		id: "2",
		title: "Trip 2",
		description: "A nice and cool trip",
		cities: [City.preview3, City.preview4],
		startDate: Date(),
		endDate: Date(),
		cost: "1000",
		user: "2"
	)
	
	/// A collection of sample trips for preview lists.
	static let previewTrips = [previewTrip1, previewTrip2]
	
}

