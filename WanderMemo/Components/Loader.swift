//
//  Loader.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 01.04.26.
//

import SwiftUI

/// A full-screen loading overlay with a custom animated indicator and message.
///
/// `Loader` presents a semi-transparent dark background with a centered card
/// containing a rotating triangle and a descriptive text. It is useful for
/// indicating ongoing background operations where user interaction should be limited.
struct Loader: View {
	
	/// The message displayed below the loading indicator.
	let text: String
	
	/// Controls the rotation animation state of the loader.
	@State private var isAnimating = false
	
	var body: some View {
		ZStack {
			Color.black.opacity(0.4)
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Triangle()
					.stroke(
						LinearGradient(colors: [.blue, .purple], startPoint: .top, endPoint: .bottom),
						lineWidth: 4
					)
					.frame(width: 60, height: 60)
					.rotationEffect(.degrees(isAnimating ? 360 : 0))
					.animation(.linear(duration: 1.2) .repeatForever(autoreverses: false), value: isAnimating)
				Text(text)
					.font(.headline)
			}
			.padding(24)
			.background(.ultraThinMaterial)
			.cornerRadius(16)
			.onAppear {
				isAnimating = true
			}
		}
	}
}

struct Triangle: Shape {
	func path(in rect: CGRect) -> Path {
		var path = Path()
		
		path.move(to: CGPoint(x: rect.midX, y: rect.minY))
		path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
		path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
		path.closeSubpath()
		
		return path
	}
}
