//
//  SignupView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import SwiftUI

struct SignupView: View {
	
	@Environment(ToastManager.self) var toast
	
	@Environment(Router.self) var router
	
	@Bindable var viewModel: ViewModel
	
    var body: some View {
		ScrollView {
			VStack {
				Image("logo")
					.resizable()
					.scaledToFit()
					.padding(30)
				FormTextField(text: $viewModel.firstName, placeholder: "First Name")
					.disabled(viewModel.isLoading)
				FormTextField(text: $viewModel.lastName, placeholder: "Last Name")
					.disabled(viewModel.isLoading)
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
				SecureField("Confirm Password", text: $viewModel.confirmPassword)
					.textContentType(.password)
					.padding()
					.background(Color(.systemGray6))
					.cornerRadius(10)
					.padding([.horizontal, .bottom], 30)
					.disabled(viewModel.isLoading)
				Button {
					viewModel.handleSignUp()
				} label: {
					Text("Sign Up")
						.frame(maxWidth: .infinity)
						.padding(20)
						.background(Color(.systemBlue))
						.foregroundColor(.white)
						.cornerRadius(10)
						.padding(.horizontal, 30)
						.contentShape(Rectangle())
				}
				Button("Sign Up") {
					viewModel.handleSignUp()
				}
				Text("Already a WanderMemo member? Tap here to log in.")
					.padding(.top, 20)
					.onTapGesture {
						router.navigateToLogin()
						router.clearPath()
					}
			}
			.navigationBarBackButtonHidden(true)
			.onAppear() {
				viewModel.onSuccess = {
					router.navigateToLogin()
					toast.showToast(message: $0, type: .success)
				}
				viewModel.onFailure = { toast.showToast(message: $0, type: .error) }
			}
			.disabled(viewModel.isLoading)
		}
    }

}

#Preview {
	SignupView(viewModel: SignupView.ViewModel(signupUseCase: 	MockSignupUseCase()))
}
