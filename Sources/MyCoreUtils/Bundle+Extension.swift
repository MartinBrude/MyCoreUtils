//
//  Bundle+Extension.swift
//  MyCoreUtils
//
//  Created by Martin Brude on 10/05/2026.
//

import Foundation

public extension Bundle {
	// Example: let items = Bundle.main.decode([TourItem].self, from: "Tour.json")
	func decode<T: Decodable>(_ type: T.Type, from filename: String) -> T {
		guard let json = url(forResource: filename, withExtension: nil) else {
			fatalError("Failed to locate \(filename) in app bundle.")
		}
		
		guard let jsonData = try? Data(contentsOf: json) else {
			fatalError("Failed to load \(filename) from app bundle.")
		}
		
		let decoder = JSONDecoder()
		
		guard let result = try? decoder.decode(T.self, from: jsonData) else {
			fatalError("Failed to decode \(filename) from app bundle.")
		}
		
		return result
	}
}
