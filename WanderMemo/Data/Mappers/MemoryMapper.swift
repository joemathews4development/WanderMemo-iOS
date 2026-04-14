//
//  MemoryMapper.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 13.04.26.
//
import Foundation

/// A mapper responsible for converting between `MemoryMapper` (data transfer object)
/// and `Memory` (domain model).
///
/// This mapper handles date parsing and formatting using an ISO8601 formatter
/// with fractional seconds.
struct MemoryMapper: Mapper {
	
	/// The domain model type.
	typealias Model = Memory
	
	/// The data transfer object type.
	typealias DTO = MemoryDTO
	
	/// Shared date formatter used for parsing and formatting dates.
	private static let formatter = WanderMemoDateFormatters.iso8601WithFractionalSeconds
	
	// Documentation in `Mapper`.
	static func toDomain(_ dto: MemoryDTO) throws -> Memory {
		guard let date = formatter.date(from: dto.date) else {
			throw MemoryMapperError.invalidDateFormat
		}
		return Memory(
			id: dto._id,
			title: dto.title,
			caption: dto.caption,
			city: dto.city,
			medias: dto.medias,
			type: dto.type,
			date: date,
			cost: dto.cost,
			visibility: dto.visibility,
			user: dto.user,
			trip: dto.trip)
	}
	
	// Documentation in `Mapper`.
	static func toDTO(_ model: Memory) throws -> MemoryDTO {
		return MemoryDTO(
			_id: model.id,
			title: model.title,
			caption: model.caption,
			city: model.city,
			medias: model.medias,
			type: model.type,
			date: formatter.string(from: model.date),
			cost: model.cost,
			visibility: model.visibility,
			user: model.user,
			trip: model.trip
		)
	}
	
}

/// Errors that can occur during mapping between `MemoryDTO` and `MEmory`.
enum MemoryMapperError: Error {
	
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
