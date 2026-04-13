//
//  TripsRespository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import Foundation

/// A repository abstraction for accessing and mutating trip data.
///
/// Implementations of `TripRepository` are responsible for fetching and
/// persisting trips from a concrete data source (e.g., a remote API or
/// local database). All operations are asynchronous and can throw errors
/// originating from networking, decoding, or storage layers.
protocol TripRepository {
	
	/// Returns all trips that belong to the given user.
	///
	/// - Parameter userId: The unique identifier of the user whose trips should be fetched.
	/// - Returns: An array of `Trip` values for the specified user. The array may be empty if the user has no trips.
	/// - Throws: An error if the trips cannot be fetched (for example, due to network failures or decoding issues).
	func getUserTrips(userId: String) async throws -> [Trip]
	
	/// Fetches full details for a specific trip belonging to a user.
	///
	/// - Parameters:
	///   - tripId: The unique identifier of the trip to retrieve.
	/// - Returns: A fully populated `Trip` instance.
	/// - Throws: An error if the trip cannot be found or retrieved.
	func getTripDetails(of tripId: String) async throws -> Trip
	
	/*func saveTrip(_ trip: Trip) async throws -> Void*/
	
	/// Creates a new trip using the provided input.
	///
	/// - Parameter input: The data transfer object containing the fields required to create a trip.
	/// - Throws: An error if the trip cannot be created or persisted.
	func createTrip(_ input: CreateTripDTO) async throws
	
}
