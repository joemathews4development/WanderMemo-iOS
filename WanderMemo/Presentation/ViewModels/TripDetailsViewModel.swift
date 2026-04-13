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

/// A view model that loads and holds details for a specific trip.
///
/// Use `loadTrip()` to trigger fetching. While a fetch is in progress, `isLoading` is `true`.
/// On success, `trip` is populated. On failure, `onFailure` is invoked on the main actor with
/// a user-presentable error message.
@Observable
final class TripDetailsViewModel {
	
	/// The loaded trip, if available. `nil` until a successful fetch completes.
	var trip: Trip? = nil
	
	/// The unique identifier of the trip to load.
	var tripId: String
	
	/// Use case that performs the domain logic to retrieve trip details.
	private let getTripDetailsUseCase: GetTripDetailsUseCase
	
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
	///   - tripId: The identifier of the trip to load.
	init(getTripDetailsUseCase: GetTripDetailsUseCase, tripId: String) {
		self.getTripDetailsUseCase = getTripDetailsUseCase
		self.tripId = tripId
	}
	
	/// Loads the trip details for `tripId` asynchronously.
	///
	/// Sets `isLoading` to `true` for the duration of the request. On success, assigns the
	/// resulting `Trip` to `trip`. On failure, constructs a user-presentable error message and
	/// invokes `onFailure` on the main actor. Errors originating from `TripMapperError` are
	/// presented with a more specific mapping-related description.
	///
	/// Threading:
	/// - The fetch is performed on a background `Task` using Swift concurrency.
	/// - UI callbacks (`onFailure`) are dispatched to the main actor.
	func loadTrip() {
		Task {
			defer { isLoading = false }
			do {
				isLoading = true
				trip = try await getTripDetailsUseCase.getTripDetails(of: tripId)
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
