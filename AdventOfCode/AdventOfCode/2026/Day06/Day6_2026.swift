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
    var stars = 2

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

        return graph.grid.itemAt(x: x, y: y) ?? 0
    }

    func partTwo(input: String?) -> Any {
        let oneRemapped   = Coordinate(x: 47, y: 30)
        let twoRemapped   = Coordinate(x: 29, y: 59)
        let threeRemapped = Coordinate(x: 56, y: 35)

        let instructions = parse(input)
        let graph = LightGridGraph(instructions: instructions)
        let grid = matchPosition(grid: graph.grid, one: oneRemapped, two: twoRemapped, three: threeRemapped)

        let one = grid.coordinate(for: 1)!
        let offset = oneRemapped.delta(to: one)

        let year = grid.coordinate(for: 2026)!
        return year.moving(xOffset: offset.x, yOffset: offset.y)
    }

    internal func matchPosition(grid: GridMap<Int>, one: Coordinate, two: Coordinate, three: Coordinate) -> GridMap<Int> {
        let oneTwoDelta   = one.delta(to: two)
        let oneThreeDelta = one.delta(to: three)

        var grid = grid

        // get the grid in the proper orientation
        // rotate the graph till the 1,2,3 delta match
        var count = 0
        var foundMatch = false
        while !foundMatch {
            guard count < 6 else {
                print("Uh... is this working?")
                // do we need to mirror/reflect the presentation instead of rotating?
                break
            }

            // test it just as it is
            if test(grid: grid, d12: oneTwoDelta, d13: oneThreeDelta) {
                foundMatch = true
            } else {
                let mirrored = grid.mirror()
                if test(grid: mirrored, d12: oneTwoDelta, d13: oneThreeDelta) {
                    foundMatch = true
                }
            }

            // if we didn't find a match, rotate and try another pass
            if !foundMatch {
                grid = grid.rotatedLeft()
                count += 1
            }
        }

        // now apply the offset from 1 to 1'
//        let oneA = grid.coordinate(for: 1)!
//        let offset = oneA.delta(to: one)
//        print("1: \(oneA) - \(offset)")
//        let twoA = grid.coordinate(for: 2)!
//        print("2: \(twoA) - \(twoA.delta(to: two))")
//        let threeA = grid.coordinate(for: 3)!
//        print("3: \(threeA) - \(threeA.delta(to: three))")

        return grid
    }

    private func test(grid: GridMap<Int>, d12: Coordinate.GridDelta, d13: Coordinate.GridDelta) -> Bool {
        let one = grid.coordinate(for: 1)!
        let two = grid.coordinate(for: 2)!
        let three = grid.coordinate(for: 3)!

        let delta12 = one.delta(to: two)
        let delta13 = one.delta(to: three)

        print("Testing:")
        print("\(delta12) vs \(d12)")
        print("\(delta13) vs \(d13)")

        return delta12 == d12 && delta13 == d13
    }
}
