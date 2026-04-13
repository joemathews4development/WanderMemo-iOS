//
//  Color+Extensions.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 02.04.26.
//

import SwiftUI

/// Extensions for convenient `Color` initialization.
///
/// This extension adds an initializer that creates a SwiftUI `Color` from a
/// hexadecimal color string in RGB or RGBA form.
extension Color {
	
	/// Creates a `Color` from a hexadecimal string.
	///
	/// - Parameter hex: A hexadecimal color string. Non-hex characters (such as `#` or `0x` prefixes,
	///   spaces, and separators) are ignored.
	///
	/// Accepted formats:
	/// - `RRGGBB` (6 hex digits), e.g. `"FF5733"` or `"#FF5733"` — alpha defaults to 1.0
	/// - `RRGGBBAA` (8 hex digits), e.g. `"FF5733FF"` — explicit alpha in the last two digits
	///
	/// Behavior:
	/// - If the string has 6 valid hex digits after trimming, it is interpreted as RGB with full opacity.
	/// - If the string has 8 valid hex digits after trimming, it is interpreted as RGBA.
	/// - Any other length results in black with full opacity.
	///
	/// Examples:
	/// ```swift
	/// Color(hex: "#1E90FF")          // DodgerBlue, opaque
	/// Color(hex: "1E90FFFF")         // DodgerBlue, alpha 1.0
	/// Color(hex: "1E90FF80")         // DodgerBlue, 50% opacity
	/// Color(hex: "0xFF0000")         // Red, opaque
	/// Color(hex: "invalid")          // Black, opaque (fallback)
	/// ```
	init (hex: String) {
		let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
		var int: UInt64 = 0
		Scanner(string: hex).scanHexInt64(&int)
		let r, g, b, a: UInt64
		switch hex.count {
			case 6: // RGB (e.g. FF5733)
				(r, g, b, a) = (int >> 16, int >> 8 & 0xFF, int & 0xFF, 255)
			case 8: // RGBA (e.g. FF5733FF)
				(r, g, b, a) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
			default:
				(r, g, b, a) = (0, 0, 0, 255)
		}
		self.init(
			.sRGB,
			red: Double(r) / 255,
			green: Double(g) / 255,
			blue: Double(b) / 255,
			opacity: Double(a) / 255
		)
	}
	
	// Note: Uses the sRGB color space to match SwiftUI's default rendering.
	
}
