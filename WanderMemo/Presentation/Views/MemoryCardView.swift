//
//  MemoryCardView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 14.04.26.
//

import SwiftUI

struct MemoryCardView: View {
	
	/// The memory for which the card is created.
	let memory: Memory
	
	var body: some View {
		ZStack(alignment: .bottom) {
			WanderMemoAsyncImage(image: memory.medias.first)
				.frame(height: 280)
				.clipped()
				.cornerRadius(20)
			LinearGradient(
				colors: [.clear, .black.opacity(0.7)],
				startPoint: .center,
				endPoint: .bottom
			)
			.cornerRadius(20)
			HStack {
				VStack(alignment: .leading, spacing: 4) {
					Text(memory.title)
						.font(.headline)
						.foregroundColor(.white)
					Text(memory.date.formatted(date: .abbreviated, time: .omitted))
						.font(.subheadline)
						.foregroundColor(.white.opacity(0.8))
				}
				.padding()
				Spacer()
			}
		}
	}
}

#Preview {
	MemoryCardView(memory: Memory.previewMemory1)
}
