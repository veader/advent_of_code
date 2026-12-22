//
//  ShovelMap.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/21/26.
//

import Foundation

enum ShovelMapInstruction: Equatable {
    case at(coordinate: Coordinate)
    case between(a: String, b: String)
    case offset(delta: Coordinate.GridDelta, a: String)
}

class ShovelMap {
    enum DiggingError: Error {
        case unknownLocation(String)
    }

    let instructions: [String: ShovelMapInstruction]
    @MainActor var locations: [String: Coordinate]

    @MainActor
    init(instructions: [String : ShovelMapInstruction]) {
        self.instructions = instructions
        self.locations = [:]
    }

    internal func dig() async throws -> Coordinate {
        try await find(location: "SHOVEL")
    }

    // TODO: Async
    internal func find(location: String) async throws -> Coordinate {
        // make sure we didn't already find this along the search
        if let coordinate = await locations[location] {
            return coordinate
        }

        // determine how we look up this location
        guard let instruction = instructions[location] else {
            throw DiggingError.unknownLocation(location)
        }

        switch instruction {
        case .at(coordinate: let c):
            // direct lookup, save and return
            await MainActor.run {
                locations[location] = c
            }
            return c
        case .between(a: let locA, b: let locB):
            // find both locations
            async let coordA = try await find(location: locA)
            async let coordB = try await find(location: locB)
            return try await between(a: coordA, b: coordB)
        case .offset(delta: let delta, a: let locA):
            async let coordA = try await find(location: locA)
            return try await offset(delta: delta, loc: coordA)
        }
    }

    internal func offset(delta: Coordinate.GridDelta, loc: Coordinate) -> Coordinate {
        return Coordinate(x: loc.x + delta.x, y: loc.y + delta.y)
        // loc.applying(delta: delta)
    }

    internal func between(a: Coordinate, b: Coordinate) -> Coordinate {
        let xDiff = abs(a.x - b.x) / 2
        let yDiff = abs(a.y - b.y) / 2
        return Coordinate(x: max(a.x, b.x) - xDiff, y: max(a.y, b.y) - yDiff)
    }
}
