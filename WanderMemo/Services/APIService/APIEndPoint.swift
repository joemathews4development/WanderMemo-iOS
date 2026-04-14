//
//  APIEndPoint.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Foundation

/// A type-safe description of backend endpoints used by the app.
///
/// Use `APIEndPoint` to build request components such as HTTP method,
/// path, and query parameters for networking. Each case maps to a
/// specific server resource and, when needed, carries associated values
/// to parameterize the request (e.g., `userId`, `tripId`).
enum APIEndPoint {
	
	/// Supported HTTP methods for requests.
	enum Method: String {
		/// Retrieve a resource (idempotent).
		case get = "GET"
		/// Create a resource or submit data.
		case post = "POST"
		/// Replace a resource.
		case put = "PUT"
		/// Delete a resource.
		case delete = "DELETE"
	}
	
	/// Register a new user account.
	case signup
	
	/// Authenticate a user and obtain a session/token.
	case login
	
	/// Load all trips that belong to a specific user.
	/// - Parameter userId: The unique identifier of the user whose trips should be fetched.
	case loadUserTrips(userId: String)
	
	/// Create a new trip for the authenticated user.
	case createTrip
	
	/// Load the details for a single trip.
	/// - Parameter tripId: The unique identifier of the trip to fetch.
	case loadTripDetails(tripId: String)
	
	/// Load memories for a single trip.
	/// - Parameter tripId: the unique identifier of the trip for which the memories are fetched.
	case loadMemories(tripId: String)
	
}

extension APIEndPoint: Hashable {
	
	/// The URL path component for the endpoint.
	/// This value is appended to the base URL when constructing requests.
	var path: String {
		switch self {
			case .signup:
				return "/auth/signup"
			case .login:
				return "/auth/login"
			case .loadUserTrips(let userId):
				return "/trips/\(userId)/user"
			case .createTrip:
				return "/trips"
			case .loadTripDetails(let tripId):
				return "/trips/\(tripId)"
			case .loadMemories(let tripId):
				return "/memories/\(tripId)/trip"
		}
	}
	
	/// The HTTP method to use when calling the endpoint.
	var method: APIEndPoint.Method {
		switch self {
			case .signup, .login, .createTrip:
				return .post
			default:
				return .get
		}
	}
	
	/// Optional query items to include in the request URL.
	/// Return `nil` when no query parameters are required.
	var queryParameters: [URLQueryItem]? {
		switch self {
			case .signup:
				return nil
			default:
				return nil
		}
	}
	
}
