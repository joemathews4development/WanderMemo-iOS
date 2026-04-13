//
//  Mapper.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 17.03.26.
//

/// A bidirectional mapping protocol between a domain `Model` and a transport `DTO`.
///
/// Conforming types provide static conversion utilities to translate between
/// domain models and their data transfer object (DTO) representations. This is
/// commonly used to isolate networking or persistence formats from the domain.
protocol Mapper {
	
	/// The domain model type used within the app's business logic.
	associatedtype Model
	
	/// The data transfer object type used for networking or persistence layers.
	associatedtype DTO
	
	/// Converts a `DTO` into its corresponding domain `Model`.
	///
	/// - Parameter dto: The source data transfer object.
	/// - Returns: The mapped domain model.
	/// - Throws: An error if the DTO cannot be converted to the domain model.
	static func toDomain(_ dto: DTO) throws -> Model
	
	/// Converts a domain `Model` into its corresponding `DTO`.
	///
	/// - Parameter model: The source domain model.
	/// - Returns: The mapped data transfer object.
	/// - Throws: An error if the model cannot be converted to a DTO.
	static func toDTO(_ model: Model) throws -> DTO
	
}
