//
//  DefaultTripsRepository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//
import Foundation

/// Default implementation of `TripRepository` that coordinates remote access
/// and maps data transfer objects (DTOs) into domain models.
///
/// This repository delegates network operations to a `TripsRemoteDataSource`
/// and uses `TripMapper` to convert between `TripDTO` and `Trip`.
final class DefaultTripsRepository: TripRepository {
	
	/// The remote source responsible for performing HTTP requests for trips.
	private let remoteDataSource: TripsRemoteDataSource
	
	/// Creates a repository with the given remote data source.
	/// - Parameter remoteDataSource: The component that talks to the backend.
	init(remoteDataSource: TripsRemoteDataSource) {
		self.remoteDataSource = remoteDataSource
	}
	
	/// Retrieves all trips for the specified user and maps them to domain models.
	/// - Parameter userId: The unique identifier of the user.
	/// - Returns: An array of `Trip` belonging to the user.
	/// - Throws: An error if the underlying network call or mapping fails.
	func getUserTrips(userId: String) async throws -> [Trip] {
		let tripDTOs = try await remoteDataSource.getUserTrips(userId: userId)
		return try tripDTOs.map { try TripMapper.toDomain($0) }
	}
	
	/// Creates a new trip using the provided input.
	/// - Parameter input: The data required to create a trip.
	/// - Throws: An error if the underlying network call fails.
	func createTrip(_ input: CreateTripDTO) async throws {
		try await remoteDataSource.createTrip(input)
	}
	
	/// Loads the details for a single trip and maps the result to a domain model.
	/// - Parameter tripId: The unique identifier of the trip to fetch.
	/// - Returns: A `Trip` representing the trip details.
	/// - Throws: An error if the underlying network call or mapping fails.
	func getTripDetails(of tripId: String) async throws -> Trip {
		let tripDTO = try await remoteDataSource.getTripDetails(of: tripId)
		return try TripMapper.toDomain(tripDTO)
	}
	
}
