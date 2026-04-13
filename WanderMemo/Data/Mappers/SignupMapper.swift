//
//  SignupMapper.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

import Foundation

/// Maps between `SignupDTO` and the domain `User` model.
///
/// `SignupMapper` enforces that a `SignupDTO` must contain an `id` when
/// converting to the domain model; otherwise it throws `SignupMapperError.missingID`.
struct SignupMapper: Mapper {
	
	/// Converts a `SignupDTO` to a domain `User`.
	///
	/// - Parameter dto: The sign-up data transfer object.
	/// - Returns: A `User` constructed from the DTO.
	/// - Throws: `SignupMapperError.missingID` if the DTO doesn't contain an `id`.
	static func toDomain(_ dto: SignupDTO) throws -> User {
		guard let id = dto.id else { throw SignupMapperError.missingID }
		return User(
			_id: id,
			firstName: dto.firstName,
			lastName: dto.lastName,
			email: dto.email
		)
	}
	
	/// Converts a domain `User` to a `SignupDTO`.
	///
	/// - Note: The `id` is set to `nil` since it's typically assigned by the
	///   backend during sign-up.
	/// - Parameter model: The domain user model.
	/// - Returns: A `SignupDTO` suitable for sending to the API.
	static func toDTO(_ model: User) -> SignupDTO {
		SignupDTO(
			id: nil,
			firstName: model.firstName,
			lastName: model.lastName,
			email: model.email
		)
	}
	
}

/// Errors that can occur during mapping between `SignupDTO` and `User`.
enum SignupMapperError: LocalizedError {
	
	/// Indicates that an expected identifier was not present in the DTO.
	case missingID
	
	/// A human-readable description of the mapping error.
	var errorDescription: String? {
		switch self {
			case .missingID:
				return "Missing ID"
		}
	}
	
}
