//
//  GetTripsUseCase.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import Foundation

/// A use-case abstraction responsible for retrieving trips for a given user.
protocol GetTripsUseCase {
	
	/// Fetches all trips that belong to the specified user.
	/// - Parameter userId: The unique identifier of the user whose trips should be fetched.
	/// - Returns: An array of `Trip` models associated with the user.
	/// - Throws: An error if the trips cannot be retrieved.
	func getUserTrips(userId: String) async throws -> [Trip]
	
}

/// Default production implementation of `GetTripsUseCase` that delegates
/// fetching to a `TripRepository`.
final class DefaultGetTripsUseCase: GetTripsUseCase {
	
	/// Creates a use case with the provided trip repository.
	/// - Parameter repository: The repository responsible for fetching trips.
	init(repository: TripRepository) {
		self.repository = repository
	}
	
	private let repository: TripRepository
	
	/// Forwards the request to the underlying repository to fetch trips for the user.
	/// - Parameter userId: The identifier of the user.
	/// - Returns: All trips associated with the user.
	/// - Throws: Any error thrown by the repository.
	func getUserTrips(userId: String) async throws -> [Trip] {
		try await repository.getUserTrips(userId: userId)
	}
	
}

/// Mock implementation of `GetTripsUseCase` for testing and previews.
///
/// Provides deterministic, in-memory data without hitting persistence or network layers.
final class MockGetTripsUseCase: GetTripsUseCase {
	
	/// Sample cities used to compose mock trips.
	static let cities: [City] = [
		City(
			id: "69a94a187d7aba60eb06fde8",
			country: "Germany",
			city: "Zwickau",
			latitude: 50.72724,
			longitude: 12.48839
		),
		City(
			id: "69a94a187d7aba60eb06fde9",
			country: "Germany",
			city: "Zweibrücken",
			latitude: 49.24686,
			longitude: 7.36977
		)
	]
	
	/// Sample trips returned by the mock use case.
	static let trips = [
		Trip(
			id: "1",
			title: "Trip 1",
			description: "A nice trip",
			cities: cities,
			startDate: Date(),
			endDate: Date(),
			cost: "1000",
			user: "1"
		),
		Trip(
			id: "2",
			title: "Trip 2",
			description: "A nice and cool trip",
			cities: cities,
			startDate: Date(),
			endDate: Date(),
			cost: "1000",
			user: "2"
		)
	]
	
	/// Returns the predefined sample trips regardless of `userId`.
	/// - Parameter userId: Ignored in this mock implementation.
	/// - Returns: The static list of sample trips.
	func getUserTrips(userId: String) async throws -> [Trip] {
		return Self.trips
	}
	
}
