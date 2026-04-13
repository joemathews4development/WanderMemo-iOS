//
//  LoginView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import SwiftUI

struct LoginView: View {
	
	@Environment(ToastManager.self) var toast
	
	@Environment(Router.self) var router
	
	@Environment(SessionManager.self) var session
	
	@Bindable var viewModel: LoginViewModel
	
    var body: some View {
        ScrollView {
			VStack {
				Image("logo")
					.resizable()
					.scaledToFit()
					.padding(30)
				FormTextField(text: $viewModel.email, placeholder: "Email")
					.keyboardType(.emailAddress)
					.textInputAutocapitalization(.never)
					.autocorrectionDisabled(true)
					.disabled(viewModel.isLoading)
				SecureField("Password", text: $viewModel.password)
					.textContentType(.password)
					.padding()
					.background(Color(.systemGray6))
					.cornerRadius(10)
					.padding([.horizontal, .bottom], 30)
					.disabled(viewModel.isLoading)
				Button {
					viewModel.login()
				} label: {
					Text("Login")
						.frame(maxWidth: .infinity)
						.padding(20)
						.background(Color(.systemBlue))
						.foregroundColor(.white)
						.cornerRadius(10)
						.padding(.horizontal, 30)
						.contentShape(Rectangle())
				}
				Text("Don't have an account? Sign up here.")
					.padding(.top, 20)
					.onTapGesture {
						router.navigateToSignUp()
					}
			}
			.navigationBarBackButtonHidden(true)
			.onAppear() {
				viewModel.onSuccess = { user, message in
					session.user = user
					router.navigateToTabbar(user: user)
					toast.showToast(message: message, type: .success)
				}
				viewModel.onFailure = { toast.showToast(message: $0, type: .error) }
			}
		}
    }
}

#Preview {
	LoginView(viewModel: LoginViewModel(useCase: MockLoginUseCase()))
}
