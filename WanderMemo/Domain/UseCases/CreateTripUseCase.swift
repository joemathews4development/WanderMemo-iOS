//
//  CreateTripUseCase.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 02.04.26.
//

import Foundation

/// A use-case abstraction responsible for creating a new trip.
///
/// Conforming types coordinate with a `TripRepository` (or similar data source)
/// to persist the trip defined by user input.
protocol CreateTripUseCase {
	
	/// Creates a new trip from the given input and persists it.
	/// - Parameter input: A data transfer object containing the details needed to create a trip.
	/// - Throws: An error if the trip cannot be created or persisted.
	func createTrip(_ input: CreateTripDTO) async throws
	
}

/// Default production implementation of `CreateTripUseCase` that delegates
/// trip creation to a `TripRepository`.
final class DefaultCreateTripUseCase: CreateTripUseCase {
	
	private let repository: TripRepository
	
	/// Creates a use case with the provided trip repository.
	/// - Parameter repository: The repository responsible for persisting trips.
	init(repository: TripRepository) {
		self.repository = repository
	}
	
	/// Forwards the creation request to the underlying repository.
	/// - Parameter input: The trip details to create.
	/// - Throws: Any error thrown by the repository during persistence.
	func createTrip(_ input: CreateTripDTO) async throws {
		try await repository.createTrip(input)
	}
	
}

/// Mock implementation of `CreateTripUseCase` for testing and previews.
///
/// This implementation does not persist data; it can be used to verify that
/// callers trigger trip creation without touching storage.
final class MockCreateTripUseCase: CreateTripUseCase {
	
	/// Simulates trip creation without persisting anything.
	/// - Parameter input: The trip details to "create".
	func createTrip(_ input: CreateTripDTO) async throws {
		print("Called create trip on Mock class")
	}
	
}
