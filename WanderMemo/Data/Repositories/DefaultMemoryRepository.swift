//
//  DefaultMemoryRepository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//
import Foundation

/// Default implementation of `MemoryRepository` that retrieves data from a remote data source.
///
/// `DefaultMemoryRepository` is responsible for:
/// - Fetching raw `MemoryDTO` objects from the remote layer
/// - Mapping DTOs into domain `Memory` models using `MemoryMapper`
///
/// This class acts as a bridge between the data layer and the domain layer.
final class DefaultMemoryRepository: MemoryRepository {
	
	/// The remote data source used to fetch memory data.
	private let remoteDataSource: MemoryRemoteDataSource
	
	/// Initializes the repository with a remote data source.
	///
	/// - Parameter remoteDataSource: A concrete implementation of `MemoryRemoteDataSource`.
	init(remoteDataSource: MemoryRemoteDataSource) {
		self.remoteDataSource = remoteDataSource
	}
	
	// Documentation in `MemoryRepository`.
	func getMemories(of trip: String) async throws -> [Memory] {
		let memoryDTOs = try await remoteDataSource.getMemories(of: trip)
		return try memoryDTOs.map({ try MemoryMapper.toDomain($0) })
	}
	
}
