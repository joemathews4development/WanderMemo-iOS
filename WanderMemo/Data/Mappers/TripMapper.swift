//
//  TripMapper.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 31.03.26.
//
import Foundation

/// A mapper responsible for converting between `TripDTO` (data transfer object)
/// and `Trip` (domain model).
///
/// This mapper handles date parsing and formatting using an ISO8601 formatter
/// with fractional seconds.
struct TripMapper: Mapper {
	
	/// The domain model type.
	typealias Model = Trip
	
	/// The data transfer object type.
	typealias DTO = TripDTO
	
	/// Shared date formatter used for parsing and formatting dates.
	private static let formatter = WanderMemoDateFormatters.iso8601WithFractionalSeconds
	
	/// Converts a `TripDTO` into a `Trip` domain model.
	///
	/// - Parameter dto: The `TripDTO` instance to convert.
	/// - Returns: A fully constructed `Trip` object.
	/// - Throws: `TripMapperError.invalidDateFormat` if date parsing fails.
	static func toDomain(_ dto: TripDTO) throws -> Trip {
		guard let startDate = formatter.date(from: dto.startDate),
			  let endDate = formatter.date(from: dto.endDate) else {
			throw TripMapperError.invalidDateFormat
		}
		
		return Trip(
			id: dto._id,
			title: dto.title,
			description: dto.description,
			cities: dto.cities,
			startDate: startDate,
			endDate: endDate,
			cost: dto.cost,
			user: dto.user
		)
	}
	
	/// Converts a `Trip` domain model into a `TripDTO`.
	///
	/// - Parameter model: The `Trip` instance to convert.
	/// - Returns: A `TripDTO` representation of the model.
	/// - Throws: This method currently does not throw, but conforms to the protocol.
	static func toDTO(_ model: Trip) throws -> TripDTO {
		return TripDTO(
			_id: model.id,
			title: model.title,
			description: model.description,
			cities: model.cities,
			startDate: formatter.string(from: model.startDate),
			endDate: formatter.string(from: model.endDate),
			cost: model.cost,
			user: model.user
		)
	}
}

/// Errors that can occur during mapping between `TripDTO` and `Trip`.
enum TripMapperError: Error {
	
	/// Indicates that one or more date strings could not be parsed.
	case invalidDateFormat
	
	/// Human-readable description of the error.
	var description: String {
		switch self {
		case .invalidDateFormat:
			return "Invalid date format"
		}
	}
}
