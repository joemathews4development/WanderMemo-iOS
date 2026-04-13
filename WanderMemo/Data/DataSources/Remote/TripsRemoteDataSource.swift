//
//  TripsRemoteDataSource.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//
 import Foundation

/// A remote data source for fetching and mutating trip data via the network.
///
/// Conforming types perform HTTP requests to the backend and translate
/// responses into `TripDTO` models. All functions are `async` and can throw
/// networking or decoding errors.
protocol TripsRemoteDataSource {
	
	/// Retrieves all trips for the specified user.
	/// - Parameter userId: The unique identifier of the user.
	/// - Returns: An array of `TripDTO` belonging to the user.
	/// - Throws: An error if the request fails or the response cannot be decoded.
	func getUserTrips(userId: String) async throws -> [TripDTO]
	
	/// Creates a new trip using the provided input.
	/// - Parameter input: The data required to create a trip.
	/// - Throws: An error if the request fails or the server returns a failure.
	func createTrip(_ input: CreateTripDTO) async throws
	
	/// Loads detailed information for a single trip.
	/// - Parameter tripId: The unique identifier of the trip to fetch.
	/// - Returns: A `TripDTO` containing the trip details.
	/// - Throws: An error if the request fails or the response cannot be decoded.
	func getTripDetails(of tripId: String) async throws -> TripDTO
	
}

/// Default implementation of `TripsRemoteDataSource` backed by `APIManager`.
///
/// This type delegates HTTP work to `APIManager.shared`, mapping endpoints from
/// `APIEndPoint` and decoding responses into DTOs.
final class TripsRemoteDataSourceImpl: TripsRemoteDataSource {
	
	/// Fetches all trips for a given user by calling the `.loadUserTrips` endpoint.
	/// - Parameter userId: The user's unique identifier.
	/// - Returns: An array of `TripDTO`.
	func getUserTrips(userId: String) async throws -> [TripDTO] {
		let tripDTOs: [TripDTO] = try await APIManager.shared.getData(from: .loadUserTrips(userId: userId))
		return tripDTOs
	}
	
	/// Sends a request to create a new trip using the `.createTrip` endpoint.
	/// - Parameter input: The payload describing the trip to create.
	func createTrip(_ input: CreateTripDTO) async throws {
		try await APIManager.shared.sendData(from: .createTrip, with: input)
	}
	
	/// Fetches the details for a single trip using the `.loadTripDetails` endpoint.
	/// - Parameter tripId: The unique identifier of the trip.
	/// - Returns: A `TripDTO` with detailed information.
	func getTripDetails(of tripId: String) async throws -> TripDTO {
		let tripDTO: TripDTO = try await APIManager.shared.getData(from: .loadTripDetails(tripId: tripId))
		return tripDTO
	}
	
}
