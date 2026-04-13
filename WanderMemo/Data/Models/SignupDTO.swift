//
//  SignupDTO.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

struct SignupDTO: Codable {
	
	var id: String?
	var firstName: String
	var lastName: String
	var email: String
	var password: String? = nil
	
}
