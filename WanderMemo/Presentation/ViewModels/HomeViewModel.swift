//
//  HomeViewModel.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import Foundation
import Observation
import CoreLocation

@Observable
class HomeViewModel {
	
	let user: User
	
	private let getTripsUseCase: GetTripsUseCase
	
	var trips: [Trip] = []
	
	var cities: [City] = []
	
	var mapCameraPosition: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 52.5200, longitude: 13.4050)
	
	var zoomMeters: Double = 5000000
	
	var isLoading: Bool = false
	
	var onSuccess: ((String) -> Void)?
	
	var onFailure: ((String) -> Void)?
	
	init(user: User, getTripsUseCase: GetTripsUseCase) {
		self.user = user
		self.getTripsUseCase = getTripsUseCase
	}
	
	func getTrips() {
		Task {
			defer { self.isLoading = false }
			do {
				self.isLoading = true
				self.trips = try await self.getTripsUseCase.getUserTrips(userId: user._id)
				self.cities = self.trips.flatMap(\.cities)
				if let firstCity = self.cities.first {
					self.mapCameraPosition = CLLocationCoordinate2D(latitude: firstCity.latitude, longitude: firstCity.longitude)
				}
			} catch {
				print(error)
				var errorMessage = "Failed to get trips: \(error.localizedDescription)"
				if let tripMapperError = error as? TripMapperError {
					errorMessage = "Failed to map trips: \(tripMapperError.description)"
				}
				await MainActor.run {
					self.onFailure?(errorMessage)
				}
			}
		}
	}
	
}

