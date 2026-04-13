//
//  APIError.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Foundation

enum APIError: Error {
	
	case invalidPath
	case invalidResponse(errorMessage: String)
	case decodingError
	
}

extension APIError: LocalizedError {
	
	var errorDescription: String? {
		switch self {
			case .invalidPath:
				return "Invalid path"
			case .invalidResponse(let errorMessage):
				return errorMessage
			case .decodingError:
				return "Decoding error"
		}
	}
	
}

struct APIErrorResponse: Codable {
	
	let errorMessage: String
	
}
