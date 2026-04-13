//
//  WanderMemoAsyncImage.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//

import SwiftUI

/// A SwiftUI view that asynchronously loads and displays an image from a URL string.
///
/// WanderMemoAsyncImage wraps `AsyncImage` to provide:
/// - A `ProgressView` while the image is loading.
/// - The fetched image, made resizable and scaled to fit, on success.
/// - A configurable SF Symbol fallback image when loading fails or the URL is invalid.
///
/// Usage example:
/// ```swift
/// WanderMemoAsyncImage(
///     image: "https://example.com/avatar.png",
///     defaultSystemImage: "person.circle"
/// )
/// ```
///
/// Notes:
/// - Pass an absolute URL string. If `image` is `nil` or cannot form a valid URL, the failure state is shown.
/// - The success and fallback images are both `.resizable()` and `.scaledToFit()`.
struct WanderMemoAsyncImage: View {
	
	/// Optional remote image URL as a `String`. If `nil` or invalid, the fallback image is displayed.
	var image: String? = nil
	
	/// SF Symbol name used as the fallback image when loading fails. Defaults to `"person.circle"`.
	var defaultSystemImage: String = "person.circle"
	
    var body: some View {
		// Displays loading, success, and failure phases for the asynchronous image request.
		AsyncImage(url: URL(string: image ?? "")) { phase in
			switch phase {
				case .empty:
					ProgressView()
				case .success(let image):
					image
						.resizable()
						.scaledToFill()
				case .failure:
					Image(systemName: defaultSystemImage)
						.resizable()
						.scaledToFit()
				@unknown default:
					EmptyView()
			}
		}
    }
}

#Preview {
    WanderMemoAsyncImage()
}
