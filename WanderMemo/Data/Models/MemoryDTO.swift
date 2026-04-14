//
//  MemoryDTO.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

struct MemoryDTO: Codable {
	
	var _id: String
	var title: String
	var caption: String
	var city: City
	var medias: [String]
	var type: MemoryType
	var date: String
	var cost: String
	var visibility: Visibility
	var user: String
	var trip: String
	
}
