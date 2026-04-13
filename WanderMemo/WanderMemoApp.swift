//
//  WanderMemoApp.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import SwiftUI

@main
struct WanderMemoApp: App {
	
	@State var toastManager = ToastManager()
	@State var session = SessionManager()
    
	var body: some Scene {
        WindowGroup {
			ZStack {
				ContentView()
					.withRouter()
					.environment(toastManager)
					.environment(session)
				if toastManager.isVisible {
					VStack {
						Spacer()
						ToastView(
							message: toastManager.message,
							type: toastManager.type
						) {
							toastManager.hideToast()
						}
						.transition(.move(edge: .bottom).combined(with: .opacity))
					}
					.animation(.easeInOut, value: toastManager.isVisible)
				}
			}
            
        }
    }
}
