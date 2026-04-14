//
//  MemoryRemoteDataSource.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

/// A data source protocol responsible for fetching memory data from a remote API.
///
/// `MemoryRemoteDataSource` defines the contract for retrieving raw `MemoryDTO`
/// objects from a network layer or external service.
protocol MemoryRemoteDataSource {
	
	/// Fetches memories for a specific trip from a remote source.
	///
	/// - Parameter trip: The unique identifier of the trip.
	/// - Returns: An array of `MemoryDTO` objects retrieved from the API.
	/// - Throws: An error if the network request or decoding fails.
	func getMemories(of trip: String) async throws -> [MemoryDTO]
	
}


/// Default implementation of `MemoryRemoteDataSource` using `APIManager`.
///
/// This implementation communicates with a backend service to fetch memory data.
final class MemoryRemoteDataSourceImpl: MemoryRemoteDataSource {
	
	// Documentation of `MemoryRemoteDataSource`.
	func getMemories(of trip: String) async throws -> [MemoryDTO] {
		let memoryDTOs: [MemoryDTO] =  try await APIManager.shared.getData(from: .loadMemories(tripId: trip))
		return memoryDTOs
	}
	
}
