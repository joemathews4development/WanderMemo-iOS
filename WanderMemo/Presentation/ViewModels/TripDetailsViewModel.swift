/// TripDetailsViewModel.swift
/// View model responsible for loading and exposing details about a single `Trip`.
///
/// This type coordinates with a domain use case (`GetTripDetailsUseCase`) to asynchronously
/// fetch a trip by its identifier, exposes loading state, and surfaces success/failure callbacks
/// that the UI layer can observe to react (e.g., show alerts or toasts).
//
//  TripDetailsViewModel.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 04.04.26.
//

import Foundation
import Observation
import CoreLocation

/// A view model that loads and holds details for a specific trip.
///
/// Use `loadTrip()` to trigger fetching. While a fetch is in progress, `isLoading` is `true`.
/// On success, `trip` is populated. On failure, `onFailure` is invoked on the main actor with
/// a user-presentable error message.
@Observable
final class TripDetailsViewModel {
	
	/// The loaded trip, if available. `nil` until a successful fetch completes.
	var trip: Trip? = nil
	
	/// The loaded memories. Empty until a successful fetch completes.
	var memories: [Memory] = []
	
	/// The unique identifier of the trip to load.
	var tripId: String
	
	/// Use case that performs the domain logic to retrieve trip details.
	private let getTripDetailsUseCase: GetTripDetailsUseCase
	
	/// Use case that performs the domain logic to retrieve the memory details.
	private let getMemoriesUseCase: GetMemoriesUseCase
	
	/// The service which calculates the route between the cities of the trip.
	private let routeService = MapKitRouteService()
	
	///  Camera position for the map view. Default is pointed at Berlin.
	var mapCameraPosition: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 52.5200, longitude: 13.4050)
	
	/// The area around the camera position that is shown in the map view.
	var zoomMeters: Double = 250000
	
	/// The routes between the cities of the trip.
	var routes: [[CLLocationCoordinate2D]] = []
	
	/// Indicates whether a fetch operation is currently in progress.
	var isLoading = false
	
	/// Optional callback invoked after a successful load.
	/// - Parameter message: A user-facing message that can be displayed by the UI.
	var onSuccess: ((String) -> Void)?
	
	/// Optional callback invoked when loading fails.
	/// - Parameter message: A user-facing error message suitable for display.
	var onFailure: ((String) -> Void)?
	
	/// Creates a new instance of the view model.
	/// - Parameters:
	///   - getTripDetailsUseCase: The use case used to fetch trip details.
	///   - getMemoriesUseCase: The use case used to fetch the memories of this trip.
	///   - tripId: The identifier of the trip to load.
	init(
		getTripDetailsUseCase: GetTripDetailsUseCase,
		getMemoriesUseCase: GetMemoriesUseCase,
		tripId: String
	) {
		self.getTripDetailsUseCase = getTripDetailsUseCase
		self.getMemoriesUseCase = getMemoriesUseCase
		self.tripId = tripId
	}
	
	/// Loads the trip details for `tripId` asynchronously.
	///
	/// Sets `isLoading` to `true` for the duration of the request. On success, assigns the
	/// resulting `Trip` to `trip`. If there are more than one city in the trip, the method to calculate routes is called.
	/// On failure, constructs a user-presentable error message and invokes `onFailure` on the main actor.
	/// Errors originating from `TripMapperError` are presented with a more specific mapping-related description.
	///
	/// Threading:
	/// - The fetch is performed on a background `Task` using Swift concurrency.
	/// - UI callbacks (`onFailure`) are dispatched to the main actor.
	func loadTripDetails() {
		Task {
			defer { isLoading = false }
			do {
				isLoading = true
				async let tripDetails = getTripDetailsUseCase.getTripDetails(of: tripId)
				async let memories = getMemoriesUseCase.getMemories(of: tripId)
				let (tripResult, memoriesResult) = try await (tripDetails, memories)
				self.trip = tripResult
				self.memories = memoriesResult
				if let cities = self.trip?.cities,
				   let firstCity = cities.first {
					self.mapCameraPosition = CLLocationCoordinate2D(latitude: firstCity.latitude, longitude: firstCity.longitude)
					if cities.count > 1 {
						loadRoutes()
					}
				}
			} catch {
				print(error)
				var errorMessage = "Failed to get trip details: \(error.localizedDescription)"
				if let tripMapperError = error as? TripMapperError {
					errorMessage = "Failed to map trips: \(tripMapperError.description)"
				}
				if let memoryMapperError = error as? MemoryMapperError {
					errorMessage = "Failed to map trips: \(memoryMapperError.description)"
				}
				await MainActor.run {
					self.onFailure?(errorMessage)
				}
			}
		}
	}
	
	/**
	 Loads the route between the cities of the trip.
	 
	 There is no loading spinner for this call as it does not need to notify the user. In case of error finding the route,
	 the user is not notified, the mapview is simply shown without any routes.
	 */
	func loadRoutes() {
		Task {
			guard let cities = trip?.cities else { return }
			var result: [[CLLocationCoordinate2D]] = []
			do {
				for i in 0..<(cities.count - 1) {
					let route = try await routeService.getRoute(
						from: CLLocationCoordinate2D(latitude: cities[i].latitude, longitude: cities[i].longitude),
						to: CLLocationCoordinate2D(latitude: cities[i+1].latitude, longitude: cities[i+1].longitude)
					)
					result.append(route)
				}
				self.routes = result
			} catch {
				print(error)
			}
		}
	}
	
}
