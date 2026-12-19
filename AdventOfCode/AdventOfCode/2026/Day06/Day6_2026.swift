//
//  Day6_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/13/26.
//

import Foundation
import RegexBuilder

struct Day6_2026: AdventDay {
    var year = 2026
    var dayNumber = 6
    var dayTitle = "Obscured Airfield"
    var stars = 1

    struct LightInstruction {
        let origin: Int
        let destinations: [Int]

        /*
         Examples:
         7-8
         6-9,8
         */
        init?(_ input: String) {
            guard
                let match = input.firstMatch(of: /(\d+)-([\d,]+)/),
                let origin = Int(match.1)
            else { return nil }

            self.origin = origin
            self.destinations = match.2.split(separator: ",").map(String.init).compactMap(Int.init)
        }
    }

    func parse(_ input: String?) -> [LightInstruction] {
        let lines = (input ?? "").lines().map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
        return lines.compactMap { LightInstruction($0) }
    }

    func partOne(input: String?) -> Any {
        let instructions = parse(input)
        let graph = LightGridGraph(instructions: instructions)
        let x = (graph.grid.width - 1) / 2
        let y = (graph.grid.height - 1) / 2

        return graph.grid.itemAt(x: x, y: y)
    }

    func partTwo(input: String?) -> Any {
        return 0
    }
}
