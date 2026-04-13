//
//  ToastManager.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 18.03.26.
//

import Observation

@Observable
class ToastManager {
	
	var message: String = ""
	var isVisible: Bool = false
	var type: ToastType = .success
	
	enum ToastType {
		case success
		case error
		case info
	}
	
	func showToast(message: String, type: ToastType = .success) {
		self.message = message
		self.type = type
		self.isVisible = true
		
		// auto dismiss
		Task {
			try? await Task.sleep(nanoseconds: 4_000_000_000)
			await MainActor.run {
				self.isVisible = false
			}
		}
	}
	
	func hideToast() {
		self.isVisible = false
	}
	
}

