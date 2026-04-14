//
//  RouteService.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 14.04.26.
//

import CoreLocation
import MapKit
import Contacts

/// Protocol providing an abstraction for computing routes between two coordinates.
/// It returns the polyline as a list of coordinates representing the route path.
/// Implementations may use MapKit or other route provider APIs.
protocol RouteService {
	
	/// Computes a route from a start coordinate to an end coordinate.
	///
	/// - Parameters:
	///   - from: The starting coordinate of the route.
	///   - to: The ending coordinate of the route.
	/// - Returns: An ordered array of `CLLocationCoordinate2D` representing the route polyline.
	/// - Throws: Throws an error if the route cannot be calculated.
	func getRoute(from: CLLocationCoordinate2D, to: CLLocationCoordinate2D) async throws -> [CLLocationCoordinate2D]
	
}

/// Concrete implementation of `RouteService` that uses MapKit's `MKDirections`
/// to calculate an automobile route between two coordinates.
final class MapKitRouteService: RouteService {
	
	/// Constructs an `MKDirections.Request` with the given start and end coordinates,
	/// sets the transport type to `.automobile`, and asynchronously calculates the route.
	/// The returned polyline coordinates represent the path of the route.
	///
	/// - Parameters:
	///   - from: The starting coordinate of the route.
	///   - to: The ending coordinate of the route.
	/// - Returns: An ordered array of `CLLocationCoordinate2D` representing the route polyline.
	/// - Throws: Throws an error if the route cannot be calculated.
	/// - Note: If no route is returned, an empty array is produced.
	func getRoute(from: CLLocationCoordinate2D, to: CLLocationCoordinate2D) async throws -> [CLLocationCoordinate2D] {
		let request = MKDirections.Request()
        let fromLocation = CLLocation(latitude: from.latitude, longitude: from.longitude)
        let toLocation = CLLocation(latitude: to.latitude, longitude: to.longitude)
        let emptyAddress = MKAddress(fullAddress: "", shortAddress: "")
        request.source = MKMapItem(location: fromLocation, address: emptyAddress)
        request.destination = MKMapItem(location: toLocation, address: emptyAddress)
		request.transportType = .automobile
		let directions = try await MKDirections(request: request).calculate()
		guard let route = directions.routes.first else { return [] }
		return Self.coordinates(from: route.polyline)
	}
	
    /// Extracts all coordinates from an `MKPolyline`.
    ///
    /// - Parameter polyline: The polyline object from which to extract coordinates.
    /// - Returns: An array of `CLLocationCoordinate2D` extracted from the polyline.
    /// - Note: Returns an empty array if the polyline contains no points.
    private static func coordinates(from polyline: MKPolyline) -> [CLLocationCoordinate2D] {
        let count = polyline.pointCount
        guard count > 0 else { return [] }
        var coords = Array(repeating: kCLLocationCoordinate2DInvalid, count: count)
        polyline.getCoordinates(&coords, range: NSRange(location: 0, length: count))
        return coords
    }
	
}
