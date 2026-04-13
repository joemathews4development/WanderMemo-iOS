//
//  DependencyContainer.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

final class DependencyContainer {
	
	static var shared: DependencyContainer = .init()
	
	private init() {}
	
	// - MARK: - Data Layer
	
	private lazy var authRepository: AuthRepository = {
		DefaultAuthRepository(remoteDataSource: AuthRemoteDataSourceImpl())
	}()
	
	private lazy var TripsRepository: TripRepository = {
		DefaultTripsRepository(remoteDataSource: TripsRemoteDataSourceImpl())
	}()
	
	// - MARK: - Domain Layer
	
	private lazy var signupUseCase: SignupUseCase = {
		DefaultSignupUseCase(repository: authRepository)
	}()
	
	private lazy var loginUseCase: LoginUseCase = {
		DefaultLoginUseCase(repository: authRepository)
	}()
	
	private lazy var getTripsUseCase: GetTripsUseCase = {
		DefaultGetTripsUseCase(repository: TripsRepository)
	}()
	
	private lazy var createTripUseCase: CreateTripUseCase = {
		DefaultCreateTripUseCase(repository: TripsRepository)
	}()
	

	// - MARK: Presentation Layer
	
	func makeSignUpViewModel() -> SignupView.ViewModel {
		SignupView.ViewModel(signupUseCase: signupUseCase)
	}
	
	func makeLoginViewModel() -> LoginViewModel {
		LoginViewModel(useCase: loginUseCase)
	}
	
	func makeHomeViewModel(user: User) -> HomeViewModel {
		HomeViewModel(user: user, getTripsUseCase: getTripsUseCase)
	}
	
	func makeCreateTripViewModel(reloadData: @escaping () -> Void) -> CreateTripViewModel {
		CreateTripViewModel(createTripUseCase: createTripUseCase, reloadData: reloadData)
	}
	
}
