//
//  MemoryTimelineView.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 14.04.26.
//

import SwiftUI

struct MemoryTimelineView: View {
	
	/// The memories for which the timeline view is created.
	let memories: [Memory]
	
	var body: some View {
		TabView {
			ForEach(memories) { memory in
				MemoryCardView(memory: memory)
					.padding(.horizontal, 16)
			}
		}
		.tabViewStyle(.page(indexDisplayMode: .automatic))
		.scaleEffect(0.95)
		.frame(height: 300)
	}
}

#Preview {
	MemoryTimelineView(memories: [Memory.previewMemory1, Memory.previewMemory2])
}
