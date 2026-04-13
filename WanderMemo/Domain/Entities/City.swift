//
//  City.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

struct City: Codable, Identifiable {
	
	var id: String
	var country: String
	var city: String
	var latitude: Double
	var longitude: Double
	
	enum CodingKeys: String, CodingKey {
		case id = "_id"
		case country, city, latitude, longitude
	}
	
}

extension City {
	
	static let preview1 = City(
		id: "1",
		country: "Germany",
		city: "Xanten",
		latitude: 51.65877,
		longitude: 6.45297
	)
	
	static let preview2 = City(
		id: "2",
		country: "Germany",
		city: "Zehlendorf",
		latitude: 552.43333,
		longitude: 13.25
	)
	
	static let preview3 = City(
		id: "3",
		country: "Germany",
		city: "Zittau",
		latitude: 50.89772,
		longitude: 14.80764
	)
	
	static let preview4 = City(
		id: "4",
		country: "Germany",
		city: "Zerbst",
		latitude: 51.966,
		longitude: 12.08517
	)
	
}
