// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public extension Double {
	static func + (lhs: Double, rhs: Int) -> Double {
		lhs + Double(rhs)
	}
}
