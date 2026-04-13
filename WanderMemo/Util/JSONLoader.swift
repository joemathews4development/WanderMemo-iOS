//
//  JSONLoader.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 04.04.26.
//

import Foundation

/// Loads and decodes a JSON file from the main app bundle into a specified `Decodable` type.
///
/// This utility function is commonly used for loading local mock data or configuration files.
///
/// - Parameter fileName: The name of the JSON file (including extension) located in the main bundle.
/// - Returns: An instance of type `T` decoded from the JSON file.
/// - Throws: This function does not throw runtime errors directly; instead, it triggers a `fatalError` if:
///   - The file cannot be found in the bundle
///   - The file data cannot be loaded
///   - The JSON decoding fails
///
/// - Note:
/// This function uses `fatalError` for simplicity and is best suited for development,
/// prototyping, or preview data. For production use, consider replacing `fatalError`
/// with proper error handling.
///
/// - Example:
/// ```swift
/// let trips: [TripDTO] = try loadJSON("trips.json")
/// ```
func loadJSON<T: Decodable>(_ fileName: String) throws -> T {
	guard let fileURL = Bundle.main.url(forResource: fileName, withExtension: nil) else {
		fatalError("Couldn't find \(fileName) in main bundle.")
	}
	guard let data = try? Data(contentsOf: fileURL) else {
		fatalError("Couldn't load Data for \(fileName).")
	}
	let decoder = JSONDecoder()
	do {
		return try decoder.decode(T.self, from: data)
	} catch {
		fatalError("Couldn't decode \(fileName): \(error)")
	}
}
