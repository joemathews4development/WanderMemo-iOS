//
//  DependencyContainer.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

/// A simple service locator that wires up the app's dependencies.
///
/// DependencyContainer centralizes construction and lifetime management for:
/// - Data layer repositories (remote data sources)
/// - Domain layer use cases
/// - Presentation layer view models (factory methods)
///
/// The container is a singleton (`shared`) to provide a single graph for the app. All
/// dependencies are created lazily to keep startup fast and to avoid unnecessary work.
///
/// Note: This is intentionally lightweight. If the project grows, consider using
/// protocol-based factories or a DI framework. For testing, you can replace
/// `DependencyContainer.shared` with a test instance that provides mocks.
final class DependencyContainer {
	
	/// Global singleton instance used throughout the app.
	static var shared: DependencyContainer = .init()
	
	/// Private to enforce the singleton pattern.
	private init() {}
	
	// MARK: - Data Layer
	/// Repositories backed by remote data sources.
	
	/// Handles authentication-related API calls.
	private lazy var authRepository: AuthRepository = {
		DefaultAuthRepository(remoteDataSource: AuthRemoteDataSourceImpl())
	}()
	
	/// Manages trip lists and creation via the trips API.
	private lazy var tripRepository: TripRepository = {
		DefaultTripsRepository(remoteDataSource: TripsRemoteDataSourceImpl())
	}()
	
	/// Provides access to memories associated with trips.
	private lazy var memoryRepository: MemoryRepository = {
		DefaultMemoryRepository(remoteDataSource: MemoryRemoteDataSourceImpl())
	}()
	
	// MARK: - Domain Layer
	/// Use cases encapsulating business logic.
	
	/// Registers a new user account.
	private lazy var signupUseCase: SignupUseCase = {
		DefaultSignupUseCase(repository: authRepository)
	}()
	
	/// Authenticates an existing user.
	private lazy var loginUseCase: LoginUseCase = {
		DefaultLoginUseCase(repository: authRepository)
	}()
	
	/// Fetches the current user's trips.
	private lazy var getTripsUseCase: GetTripsUseCase = {
		DefaultGetTripsUseCase(repository: tripRepository)
	}()
	
	/// Creates a new trip for the current user.
	private lazy var createTripUseCase: CreateTripUseCase = {
		DefaultCreateTripUseCase(repository: tripRepository)
	}()
	
	/// Loads details for a specific trip.
	private lazy var getTripDetailsUseCase: GetTripDetailsUseCase = {
		DefaultGetTripDetailsUseCase(repository: tripRepository)
	}()
	
	/// Retrieves memories for a given trip.
	private lazy var getMemoriesUseCase: GetMemoriesUseCase = {
		DefaultGetMemoriesUseCase(repository: memoryRepository)
	}()
	

	// MARK: - Presentation Layer
	/// Factory methods for constructing view models.
	
	/// Creates a view model for the sign-up screen.
	/// - Returns: Configured `SignupView.ViewModel` using the signup use case.
	func makeSignUpViewModel() -> SignupView.ViewModel {
		SignupView.ViewModel(signupUseCase: signupUseCase)
	}
	
	/// Creates a view model for the login screen.
	/// - Returns: Configured `LoginViewModel` using the login use case.
	func makeLoginViewModel() -> LoginViewModel {
		LoginViewModel(useCase: loginUseCase)
	}
	
	/// Creates a view model for the home screen.
	/// - Parameter user: The authenticated user for whom to load trips.
	/// - Returns: Configured `HomeViewModel`.
	func makeHomeViewModel(user: User) -> HomeViewModel {
		HomeViewModel(user: user, getTripsUseCase: getTripsUseCase)
	}
	
	/// Creates a view model for the create-trip screen.
	/// - Parameter reloadData: Callback to refresh the trips list after creation.
	/// - Returns: Configured `CreateTripViewModel`.
	func makeCreateTripViewModel(reloadData: @escaping () -> Void) -> CreateTripViewModel {
		CreateTripViewModel(createTripUseCase: createTripUseCase, reloadData: reloadData)
	}
	
	/// Creates a view model for the trip details screen.
	/// - Parameter trip: The identifier of the trip to display.
	/// - Returns: Configured `TripDetailsViewModel`.
	func makeTripDetailsViewModel(for trip: String) -> TripDetailsViewModel {
		TripDetailsViewModel(getTripDetailsUseCase: getTripDetailsUseCase, getMemoriesUseCase: getMemoriesUseCase, tripId: trip)
	}
	
}
