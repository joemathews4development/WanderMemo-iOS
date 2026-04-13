//
//  GetTripDetailsUseCase.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 04.04.26.
//

/// A use case that fetches detailed information about a specific trip for a given user.
///
/// Implementations coordinate with a data source (for example, a repository) to
/// retrieve the domain model `Trip` and surface any underlying errors.
protocol GetTripDetailsUseCase {
	
	/// Retrieves the details of a trip.
	///
	/// - Parameters:
	///   - tripId: The unique identifier of the trip to fetch.
	/// - Returns: A fully populated `Trip` domain model.
	/// - Throws: An error if the trip cannot be found or the request fails.
	func getTripDetails(of tripId: String) async throws -> Trip
	
}

/// Default implementation of `GetTripDetailsUseCase` that delegates to a `TripRepository`.
///
/// This type performs no additional transformation; it simply forwards the call
/// to the repository and returns the resulting `Trip`.
final class DefaultGetTripDetailsUseCase: GetTripDetailsUseCase {
	
	/// The underlying repository used to load trip details.
	private let repository: TripRepository
	
	/// Creates a new use case with the given repository.
	/// - Parameter repository: The repository that provides trip data.
	init(repository: TripRepository) {
		self.repository = repository
	}
	
	/// See `GetTripDetailsUseCase.getTripDetails(of:for:)`.
	func getTripDetails(of tripId: String) async throws -> Trip {
		try await repository.getTripDetails(of: tripId)
	}
	
}

/// Mock implementation of `GetTripDetailsUseCase` for previews and tests.
///
/// Returns a predefined preview trip regardless of the input parameters.
final class MockGetTripDetailsUseCase: GetTripDetailsUseCase {
	
	/// Returns a static preview trip (`Trip.previewTrip1`).
	/// - Note: Ignores `tripId` and `user`.
	func getTripDetails(of tripId: String) async throws -> Trip {
		Trip.previewTrip1
	}
	
}
