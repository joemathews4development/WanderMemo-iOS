//
//  APIManager.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Foundation

final class APIManager {
	
	typealias NetworkResponse = (data: Data, response: URLResponse)
	
	static	let	shared = APIManager()
	
	private let baseURL = Config.baseURL
	
	private let session = URLSession.shared
	
	private let encoder = JSONEncoder()
	
	private let decoder = JSONDecoder()
	
	func getData<D: Decodable>(from endPoint: APIEndPoint) async throws -> D {
		let request = try createRquest(from: endPoint)
		let response: NetworkResponse = try await session.data(for: request)
		guard (200...299).contains((response.response as? HTTPURLResponse)?.statusCode ?? 0) else {
			guard let errorMessage = String(data: response.data, encoding: .utf8) else {
				throw APIError.invalidResponse(errorMessage: "Invalid response from API")
			}
			throw APIError.invalidResponse(errorMessage: errorMessage)
		}
		guard let decodedData = try? decoder.decode(D.self, from: response.data) else {
			throw APIError.decodingError
		}
		return decodedData
	}
	
	func sendData<D: Decodable, E: Encodable>(from endPoint: APIEndPoint, with body: E) async throws -> D {
		let request = try createRquest(from: endPoint)
		let data = try encoder.encode(body)
		let response: NetworkResponse = try await session.upload(for: request, from: data)
		guard (200...299).contains((response.response as? HTTPURLResponse)?.statusCode ?? 0) else {
			guard let error = try? decoder.decode(APIErrorResponse.self, from: response.data) else {
				throw APIError.invalidResponse(errorMessage: "Invalid response from API")
			}
			throw APIError.invalidResponse(errorMessage: error.errorMessage)
		}
		guard let decodedData = try? decoder.decode(D.self, from: response.data) else {
			throw APIError.decodingError
		}
		return decodedData
	}
	
	func sendData<E: Encodable>(from endPoint: APIEndPoint, with body: E) async throws {
		let request = try createRquest(from: endPoint)
		let data = try encoder.encode(body)
		let response: NetworkResponse = try await session.upload(for: request, from: data)
		guard (200...299).contains((response.response as? HTTPURLResponse)?.statusCode ?? 0) else {
			guard let error = try? decoder.decode(APIErrorResponse.self, from: response.data) else {
				throw APIError.invalidResponse(errorMessage: "Invalid response from API")
			}
			throw APIError.invalidResponse(errorMessage: error.errorMessage)
		}
	}
	
}

private extension APIManager {
	
	func createRquest(from endPoint: APIEndPoint) throws -> URLRequest {
		let urlString = baseURL + endPoint.path
		guard let url = URL(string: urlString),
			  var urlComponents = URLComponents(string: endPoint.path) else {
			throw APIError.invalidPath
		}
		if let queryItems = endPoint.queryParameters {
			urlComponents.queryItems = queryItems
		}
		var request = URLRequest(url: url)
		request.httpMethod = endPoint.method.rawValue
		if let token = UserDefaultsManager.getToken() {
			request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
		}
		request.setValue("application/json", forHTTPHeaderField: "Content-Type")
		return request
	}
	
}
