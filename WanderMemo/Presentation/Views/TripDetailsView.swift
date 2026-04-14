//
//  TripDetailsView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//

import SwiftUI
import MapKit

struct TripDetailsView: View {
	
	/// The view model which manages this view
	@Bindable var viewModel: TripDetailsViewModel
	
	/// The environment variable for accessing the toast.
	@Environment(ToastManager.self) var toast
	
	/// Shared date formatter used for parsing and formatting dates.
	private static let formatter = WanderMemoDateFormatters.humanReadableDateFormatter
	
	/// The camera position for the map view.
	@State private var cameraPosition: MapCameraPosition = .region(
		MKCoordinateRegion(
			center: .init(latitude: 52.5200, longitude: 13.4050),
			latitudinalMeters: 500000,
			longitudinalMeters: 500000
		)
	)
	
    var body: some View {
		VStack {
			tripHeaderView
				.padding()
				.frame(maxWidth: .infinity, alignment: .center)
				.background(
					LinearGradient(gradient: Gradient(colors: [.topGradient, .bottomGradient]), startPoint: .topLeading, endPoint: .bottomTrailing)
				)
			mapView
			MemoriesView
		}
		.onAppear {
			viewModel.onFailure = { toast.showToast(message: $0, type: .error) }
		}
		.task {
			viewModel.loadTripDetails()
		}
		.loading(viewModel.isLoading, text: "Loading trip details...")
    }
	
	@ViewBuilder
	var tripHeaderView: some View {
		VStack {
			Text(viewModel.trip?.title ?? "")
				.font(Font.largeTitle.bold())
			Text("\(Self.formatter.string(from: viewModel.trip?.startDate ?? Date())) - \(Self.formatter.string(from: viewModel.trip?.endDate ?? Date()))")
				.font(Font.title2.weight(.medium))
				.padding(.horizontal)
			Text(viewModel.trip?.cities.map({ $0.city }).joined(separator: ", ") ?? "")
				.font(Font.title3.weight(.medium))
				.padding(.horizontal)
			HStack {
				Button {
					
				} label: {
					Text("Edit trip")
						.padding()
						.background(.white)
						.foregroundStyle(.bottomGradient)
						.clipShape(RoundedRectangle(cornerRadius: 10))
				}				
				Button {
					
				} label: {
					Text("Create a new memory")
						.padding()
						.background(.white)
						.foregroundStyle(.bottomGradient)
						.clipShape(RoundedRectangle(cornerRadius: 10))
				}
			}
		}
		.foregroundStyle(Color.white)
	}
	
	
	@ViewBuilder
	var mapView: some View {
		Map(position: $cameraPosition) {
			ForEach(viewModel.trip?.cities ?? []) { city in
				Marker(city.city, coordinate: CLLocationCoordinate2D(latitude: city.latitude, longitude: city.longitude))
			}
			ForEach(viewModel.routes.indices, id: \.self) { index in
				let coordinates = viewModel.routes[index]
				MapPolyline(coordinates: coordinates)
					.stroke(.blue, lineWidth: 4)
			}
		}
		.onChange(of: viewModel.mapCameraPosition.latitude, { _, _ in
			let region = MKCoordinateRegion(
				center: viewModel.mapCameraPosition,
				latitudinalMeters: viewModel.zoomMeters,
				longitudinalMeters: viewModel.zoomMeters
			)
			cameraPosition = .region(region)
		})
		.ignoresSafeArea(edges: .all)
		.frame(maxWidth: .infinity, minHeight: 300)
		.clipShape(RoundedRectangle(cornerRadius: 20))
		.padding([.bottom, .horizontal], 10)
	}
	
	@ViewBuilder
	var MemoriesView: some View {
		Text("Memories")
	}
	
}

#Preview {
	let viewModel = TripDetailsViewModel(getTripDetailsUseCase: MockGetTripDetailsUseCase(), getMemoriesUseCase: MockGetMemoriesUseCase(), tripId: "1")
	viewModel.trip = Trip.previewTrip1
	return TripDetailsView(viewModel: {
		viewModel.trip = Trip.previewTrip1
		return viewModel
	}())
}
