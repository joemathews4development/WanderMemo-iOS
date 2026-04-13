//
//  ToastView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 18.03.26.
//

import SwiftUI

/// A lightweight toast notification view for displaying brief messages to the user.
///
/// `ToastView` presents a message with a contextual background color based on
/// the toast type (e.g., success, error, info) and includes a close button
/// for manual dismissal.
struct ToastView: View {
	
	/// The message displayed inside the toast.
	var message: String
	
	/// The type of toast, which determines styling such as background and text color.
	var type: ToastManager.ToastType
	
	/// Closure executed when the user taps the close button.
	var onClose: () -> Void
	
	var body: some View {
		HStack {
			Text(message)
				.foregroundStyle(type == .info ? Color.black : Color(.white))
				.multilineTextAlignment(.leading)
				.frame(maxWidth: .infinity, alignment: .leading)
			Button(action: onClose) {
				Image(systemName: "xmark")
					.foregroundStyle(type == .info ? Color.black : Color(.white))
			}
		}
		.padding()
		.background(type == .success ? Color.green : type == .error ? Color.red : Color(.systemGray6))
		.cornerRadius(12)
		.padding(.horizontal, 16)
		.padding(.bottom, 20)
		.shadow(radius: 5)
	}
}

#Preview {
	@Previewable @State var toastManager = ToastManager()
	ToastView(message: "Success", type: .success, onClose: toastManager.hideToast)
}
