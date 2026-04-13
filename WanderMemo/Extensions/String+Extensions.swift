//
//  String+Extensions.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 26.03.26.
//

import Foundation

/// Convenience validation helpers for common string inputs used across the app.
///
/// These methods use regular expressions to validate email addresses and password
/// strength requirements in a lightweight, dependency-free manner.
extension String {
	
	/// Returns whether the string is a syntactically valid email address.
	///
	/// This check uses a conservative regular expression intended for general UI
	/// validation. It does not guarantee deliverability.
	///
	/// - Returns: `true` if the string matches a basic email pattern; otherwise `false`.
	func isValidEmail() -> Bool {
		let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
		return NSPredicate(format: "SELF MATCHES %@", emailRegex)
			.evaluate(with: self)
	}
	
	/// Returns whether the string satisfies the app's password strength policy.
	///
	/// Policy: at least 8 characters, including at least one lowercase letter,
	/// one uppercase letter, and one digit.
	///
	/// - Returns: `true` if the string meets the policy; otherwise `false`.
	func isValidPassword() -> Bool {
		let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d).{8,}$"
		return NSPredicate(format: "SELF MATCHES %@", passwordRegex)
			.evaluate(with: self)
	}
	
}
