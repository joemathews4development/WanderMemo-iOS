//
//  GetMemories.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

/// A use case protocol responsible for retrieving memories for a given trip.
///
/// This abstraction allows different implementations (e.g., real data source,
/// mock data) while keeping the domain layer independent from infrastructure.
protocol GetMemoriesUseCase {
	
	/// Fetches memories associated with a specific trip.
	///
	/// - Parameter trip: The unique identifier of the trip.
	/// - Returns: An array of `Memory` objects.
	/// - Throws: An error if the operation fails (e.g., repository or network issues).
	func getMemories(of trip: String) async throws -> [Memory]
	
}

/// Default implementation of `GetMemoriesUseCase` that retrieves data
/// from a `MemoryRepository`.
///
/// This is typically used in production where real data sources are required.
final class DefaultGetMemoriesUseCase: GetMemoriesUseCase {
	
	/// The repository used to fetch memories.
	private let repository: MemoryRepository
	
	/// Initializes the use case with a given repository.
	///
	/// - Parameter repository: A concrete implementation of `MemoryRepository`.
	init(repository: MemoryRepository) {
		self.repository = repository
	}
	
	// Documentation in `GetMemoriesUseCase`.
	func getMemories(of trip: String) async throws -> [Memory] {
		try await repository.getMemories(of: trip)
	}
	
}

/// Mock implementation of `GetMemoriesUseCase` for testing and previews.
///
/// This implementation returns static sample data and does not perform
/// any real data fetching.
final class MockGetMemoriesUseCase: GetMemoriesUseCase {
	
	// Documentation in `GetMemoriesUseCase`.
	func getMemories(of trip: String) async throws -> [Memory] {
		[Memory.previewMemory1, Memory.previewMemory2]
	}
	
}
