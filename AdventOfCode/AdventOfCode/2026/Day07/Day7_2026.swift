//
//  Day7_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/20/26.
//

import Foundation
import RegexBuilder

struct Day7_2026: AdventDay {
    var year = 2026
    var dayNumber = 7
    var dayTitle = "Lava Flows"
    var stars = 1

    func parse(_ input: String?) -> [String: ShovelMapInstruction] {
        var dictionary: [String: ShovelMapInstruction] = [:]

        // TODO: can we assume there will only be one declaration for each node? (ie: will "A" only appear once on the left side?)

        (input ?? "").lines().forEach { line in
            if let match = line.firstMatch(of: /(\w+) is at (\d+),(\d+)/), let x = Int(match.2), let y = Int(match.3) {
                // A is at 10606,13707
                let loc = String(match.1)
                let inst = ShovelMapInstruction.at(coordinate: Coordinate(x: x, y: y))
                if let i = dictionary[loc] {
                    print("! Existing value for \(loc). AT")
                    if case .at(_) = i {
                        print("\tNot overriding AT")
                    } else {
                        print("\tOverriding...")
                        dictionary[loc] = inst
                    }
                } else {
                    dictionary[loc] = inst
                }
            } else if let match = line.firstMatch(of: /(\w+) is between (\w+) and (\w+)/) {
                // D is between E and B
                let loc = String(match.1)
                let inst = ShovelMapInstruction.between(a: String(match.2), b: String(match.3))
                if let i = dictionary[loc] {
                    print("! Existing value for \(loc). BETWEEN")
                    if case .at(_) = i {
                        print("\tNot overriding AT")
                    } else {
                        print("\tOverriding...")
                        dictionary[loc] = inst
                    }
                } else {
                    dictionary[loc] = inst
                }
            } else if let match = line.firstMatch(of: /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/), let x = Int(match.2), let y = Int(match.3) {
                // B is +17,-161 from A
                let loc = String(match.1)
                let inst = ShovelMapInstruction.offset(delta: Coordinate.GridDelta(x: x, y: y), a: String(match.4))
                if let i = dictionary[loc] {
                    print("! Existing value for \(loc). OFFSET")
                    if case .at(_) = i {
                        print("\tNot overriding AT")
                    } else {
                        print("\tOverriding...")
                        dictionary[loc] = inst
                    }
                } else {
                    dictionary[loc] = inst
                }
            }
        }

        return dictionary
    }

    func partOne(input: String?) async -> Any {
        let instructions = parse(input)
        let shovelMap = await ShovelMap(instructions: instructions)
        do {
            let answer = try await shovelMap.dig()
            return "\(answer.x),\(answer.y)"
        } catch {
            return "0,0"
        }
    }

    func partTwo(input: String?) -> Any {
        return 0
    }


    // MARK: -
}

