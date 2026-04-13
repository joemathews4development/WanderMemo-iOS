//
//  MemoryRepository.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

protocol MemoryRepository {
	
	func getMemories(of trip: String) async throws -> [Memory]
	
}
