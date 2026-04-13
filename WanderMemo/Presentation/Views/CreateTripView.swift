//
//  CreateTripView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 02.04.26.
//

import SwiftUI

struct CreateTripView: View {
	
	@Bindable var viewModel: CreateTripViewModel
	
	@Environment(ToastManager.self) var toast
	
	@Environment(\.dismiss) private var dismiss
	
    var body: some View {
		NavigationStack {
			Form {
				Section(header: Text("Create a new trip")) {
					TextField("Trip name", text: $viewModel.title)
					Section("Description") {
						TextEditor(text: $viewModel.description)
							.frame(minHeight: 120)
					}
					DatePicker("Start date", selection: $viewModel.startDate, displayedComponents: .date)
					DatePicker("End date", selection: $viewModel.endDate, displayedComponents: .date)
				}
			}
			.toolbar {
				ToolbarItem(placement: .cancellationAction) {
					Button("Cancel") { dismiss() }
				}
				
				ToolbarItem(placement: .confirmationAction) {
					Button("Create") {
						viewModel.createTrip()
					}
					.disabled(viewModel.title.isEmpty)
				}
			}
		}
		   .onAppear() {
			   viewModel.onSuccess = { message in
				   dismiss()
				   viewModel.reloadData()
				   
				   toast.showToast(message: message, type: .success)
			   }
			   viewModel.onFailure = { toast.showToast(message: $0, type: .error) }
		   }
    }
}

#Preview {
	CreateTripView(viewModel: CreateTripViewModel(createTripUseCase: MockCreateTripUseCase(), reloadData: {}))
		.environment(ToastManager())
}
