//
//  TripDTO.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import Foundation

struct TripDTO: Codable {
	
	let _id: String
	let title: String
	let description: String
	let cities: [City]
	let startDate: String
	let endDate: String
	let cost: String
	let user: String
	
}

struct CreateTripDTO: Codable {
	
	let title: String
	let description: String
	let startDate: String
	let endDate: String
	let cost: String
	
}
