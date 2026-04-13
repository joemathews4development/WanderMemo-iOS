//
//  CreateTripViewModel.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 02.04.26.
//

import Foundation
import Observation

@Observable
class CreateTripViewModel {
	
	var title: String = ""
	
	var description: String = ""
	
	var startDate: Date = Date()
	
	var endDate: Date = Date()
	
	var cost: String = ""
	
	private let createTripUseCase: CreateTripUseCase
	
	var onSuccess: ((String) -> Void)?
	
	var onFailure: ((String) -> Void)?
	
	var isLoading: Bool = false
	
	let reloadData: () -> Void
	
	init(createTripUseCase: CreateTripUseCase, reloadData: @escaping () -> Void) {
		self.createTripUseCase = createTripUseCase
		self.reloadData = reloadData
	}
	
	
	func createTrip() {
		isLoading = true
		let formatter = WanderMemoDateFormatters.iso8601WithFractionalSeconds
		let createTripDTO = CreateTripDTO(
			title: title,
			description: description,
			startDate: formatter.string(from: startDate),
			endDate: formatter.string(from: endDate),
			cost: cost
		)
		Task {
			defer { isLoading = false }
			do {
				try await createTripUseCase.createTrip(createTripDTO)
				await MainActor.run {
					onSuccess?("Successfully created a trip")
				}
			} catch {
				print(error)
				await MainActor.run {
					onFailure?("Failed to create a new trip: \(error.localizedDescription)")
				}
			}
		}
	}
	
	
}
