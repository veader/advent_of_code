//
//  Day2_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/2/26.
//

import Foundation

struct Day2_2026: AdventDay {
    var year = 2026
    var dayNumber = 2
    var dayTitle = "Fulminating Farmland"
    var stars = 2

    /// color waypoints, in order
    let waypoints = "roygbv"

    func partOne(input: String?) -> Any {
        let instructions = (input ?? "").charSplit()

        let ring = DataRing(waypoints.charSplit())
        var distance = 0

        for i in instructions {
            guard let d = ring.distance(to: i) else {
                print("Unable to move to '\(i)' from '\(ring.current)'")
                continue
            }

            ring.move(d)
            distance += d
        }

        return distance
    }

    func partTwo(input: String?) -> Any {
        var instructions = (input ?? "").trimmingCharacters(in: .whitespacesAndNewlines).charSplit()
        var updatedInstructions: [String] = []
        var distance = 0

        let ring = DataRing(waypoints.charSplit())
        while !instructions.isEmpty {
            // determine the distance for each remaining
            let remaining = Set(instructions)
            let sorted = remaining.sorted(by: { (ring.distance(to: $0) ?? 0) > (ring.distance(to: $1) ?? 0) })
            let max = sorted.first!

            // adjust the ring
            let d = ring.distance(to: max)!
            ring.move(d)
            distance += d

            // remove this instruction
            updatedInstructions.append(max)
            let idx = instructions.firstIndex(of: max)!
            instructions.remove(at: idx)
        }

        print("BEFORE: \(instructions)")
        print("AFTER:  \(updatedInstructions)")

        return distance
    }

    class DataRing<Element: Equatable> {
        private let data: [Element]
        private var idx: Int = 0

        init(_ input: [Element]) {
            self.data = input
        }

        /// Value at the current index within the ring buffer
        var current: Element {
            data[idx]
        }

        /// What is the value at the given index.
        ///
        /// - Note: Returns `nil` if index is invalid.
        func at(_ index: Int) -> Element? {
            guard data.indices.contains(index) else { return nil }
            return data[index]
        }

        /// What is the distance from the current element to the given one.
        ///
        /// - Note: Returns `nil` if element doesn't exist in the buffer.
        func distance(to e: Element) -> Int? {
            // the item must be in our collection somewhere
            guard data.contains(e) else { return nil }

            // start on the next item from the current index
            var distance = 1
            var searchIdx = next(index: idx)

            while data[searchIdx] != e {
                searchIdx = next(index: searchIdx)
                distance += 1
            }

            return distance
        }

        /// Move the current location in the buffer the given distance.
        func move(_ distance: Int) {
            var moved = 0
            var index = idx

            while moved < distance {
                index = next(index: index)
                moved += 1
            }

            idx = index
        }

        /// What is the next index after the current index?
        private func next(index: Int) -> Int {
            (index + 1) % data.count
        }
    }
}
