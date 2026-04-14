//
//  WanderMemoDateFormatter.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 02.04.26.
//

import Foundation

/// A collection of shared date formatters used across the app.
///
/// `WanderMemoDateFormatters` centralizes commonly used `ISO8601DateFormatter`
/// configurations to ensure consistent date parsing and formatting.
enum WanderMemoDateFormatters {
	
	/// An ISO8601 date formatter configured with fractional seconds.
	///
	/// This formatter supports full internet date-time format including
	/// milliseconds (e.g., `2024-03-10T12:34:56.789Z`).
	///
	/// Use this formatter when working with backend APIs that return
	/// timestamps including fractional seconds.
	static let iso8601WithFractionalSeconds: ISO8601DateFormatter = {
		let formatter = ISO8601DateFormatter()
		formatter.formatOptions = [
			.withInternetDateTime,
			.withFractionalSeconds
		]
		return formatter
	}()
	
	/**
	 A date formatter configured to display date in human readable format.
	 
	 This formatter takes the date format `dd MMM yyyy`.
	 For a given date 25.03.2026, it converts into 25 Mar 2026
	 */
	static let humanReadableDateFormatter: DateFormatter = {
		let formatter = DateFormatter()
		formatter.dateFormat = "dd MMM yyyy"
		return formatter
	}()
	
}
