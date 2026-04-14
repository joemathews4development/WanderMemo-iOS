//
//  HomeView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import SwiftUI
import MapKit

struct HomeView: View {
	
	/// The environment variable for accessing the router.
	@Environment(Router.self) var router
	
	/// The environment variable for accessing the toast.
	@Environment(ToastManager.self) var toast
	
	/// The view model which manages this view.
	var viewModel: HomeViewModel
	
	/// Boolean determining the display of creae trip view.
	@State private var showingCreateTrip = false
	
	/// The camera position for the map view.
	@State private var cameraPosition: MapCameraPosition = .region(
		MKCoordinateRegion(
			center: .init(latitude: 52.5200, longitude: 13.4050),
			latitudinalMeters: 5000000,
			longitudinalMeters: 5000000
		)
	)
	
	var body: some View {
		ScrollView {
			VStack {
				userInfo
					.padding()
				Map(position: $cameraPosition) {
					ForEach(viewModel.cities) { city in
						Marker(city.city, coordinate: CLLocationCoordinate2D(latitude: city.latitude, longitude: city.longitude))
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
				tripsView
			}
		}
		.navigationBarTitleDisplayMode(.inline)
		.toolbar(.hidden, for: .navigationBar)
		.onAppear {
			viewModel.onFailure = { toast.showToast(message: $0, type: .error) }
		}
		.task {
			viewModel.getTrips()
		}
		.sheet(isPresented: $showingCreateTrip) {
			CreateTripView(viewModel: DependencyContainer.shared.makeCreateTripViewModel(reloadData: viewModel.getTrips))
		}
		.loading(viewModel.isLoading, text: "Loading trips...")
    }
	
	@ViewBuilder
	var userInfo: some View {
		HStack(spacing: 20) {
			WanderMemoAsyncImage(image: viewModel.user.profileImage)
				.frame(width: 80, height: 80)
				.clipShape(Circle())
			Text("Hello, \(viewModel.user.firstName) \(viewModel.user.lastName)")
		}
		.frame(maxWidth: .infinity, alignment: .leading)
	}
	
	@ViewBuilder
	var tripsView: some View {
		LazyVStack {
			HStack {
				Text("Trips")
					.font(Font.largeTitle.bold())
					.padding(.horizontal)
				Button {
					showingCreateTrip = true
				} label: {
					Text("Create a new trip")
						.padding()
						.background(Color(hex: "#6356B7"))
						.foregroundStyle(Color.white)
						.clipShape(RoundedRectangle(cornerRadius: 10))
				}
			}
			.frame(maxWidth: .infinity, alignment: .leading)
            ForEach(viewModel.trips, id: \.id) { trip in
                VStack(alignment: .leading, spacing: 8) {
                    WanderMemoAsyncImage(image: "https://picsum.photos/1200/600")
                        .frame(maxWidth: .infinity, minHeight: 160, maxHeight: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal)
                    Text(trip.title)
                        .font(.headline)
                        .padding(.horizontal)
                    Text(trip.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                }
				.onTapGesture {
					router.navigateToTripDetails(tripId: trip.id)
				}
                .padding(.bottom, 8)
            }
		}
	}
	
}

#Preview {
	HomeView(viewModel: HomeViewModel(user: User.previewUser, getTripsUseCase: MockGetTripsUseCase()))
		.environment(ToastManager())
}
