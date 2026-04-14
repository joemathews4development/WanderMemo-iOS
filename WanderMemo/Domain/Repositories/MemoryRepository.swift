//
//  MemoryRepository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

/// A repository protocol responsible for fetching memories related to a specific trip.
///
/// `MemoryRepository` defines the contract for data access, allowing different
/// implementations (e.g., network, local storage, mock data) to provide memories.
protocol MemoryRepository {
	
	/// Retrieves all memories associated with a given trip.
		///
		/// - Parameter trip: The unique identifier of the trip.
		/// - Returns: An array of `Memory` objects belonging to the trip.
		/// - Throws: An error if the fetch operation fails (e.g., network or decoding issues).
	func getMemories(of trip: String) async throws -> [Memory]
	
}
