//
//  LoginDTO.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 18.03.26.
//

struct LoginDTO: Codable {
	
	var email: String
	var password: String
	
}

struct LoginResponseDTO: Codable {
	
	var token: String
	var user: User
	
	enum CodingKeys: String, CodingKey {
		case token = "authToken"
		case user = "payload"
	}
	
}
