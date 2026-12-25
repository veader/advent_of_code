//
//  ShovelMap.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/21/26.
//

import Foundation

enum ShovelMapInstruction: Identifiable, Equatable, Hashable, CustomDebugStringConvertible {
    case at(loc: String, coordinate: Coordinate)
    case between(loc: String, a: String, b: String)
    case offset(loc: String, delta: Coordinate.GridDelta, a: String)

    var id: String { debugDescription }

    var debugDescription: String {
        switch self {
        case .at(loc: let loc, coordinate: let c):
            "\(loc) is at \(c.x),\(c.y)"
        case .offset(loc: let loc, delta: let delta, a: let locA):
            "\(loc) is \(delta.x),\(delta.y) from \(locA)"
        case .between(loc: let loc, a: let locA, b: let locB):
            "\(loc) is between \(locA) and \(locB)"
        }
    }
}

class ShovelMap {
    enum DiggingError: Error {
        case unknownLocation(String)
    }

    let input: String
    var instructions: [String: [ShovelMapInstruction]]
    var altInstructions: [String: [ShovelMapInstruction]]

    @MainActor var locations: [String: Coordinate]

    @MainActor
    init(input: String) {
        self.input = input
        self.instructions = [:]
        self.altInstructions = [:]
        self.locations = [:]
    }

    @MainActor
    internal func parseInput() async {
        input.lines().forEach { line in
            if let match = line.firstMatch(of: /(\w+) is at ([+-]?\d+),([+-]?\d+)/), let x = Int(match.2), let y = Int(match.3) {
                // A is at 10606,13707
                let loc = String(match.1)
                let inst = ShovelMapInstruction.at(loc: loc, coordinate: Coordinate(x: x, y: y))
                instructions[loc] = (instructions[loc] ?? []) + [inst]
            } else if let match = line.firstMatch(of: /(\w+) is between (\w+) and (\w+)/) {
                // D is between E and B
                let loc = String(match.1)
                let locA = String(match.2)
                let locB = String(match.3)

                let inst = ShovelMapInstruction.between(loc: loc, a: locA, b: locB)
                instructions[loc] = (instructions[loc] ?? []) + [inst]

                // add locA and locB as an alternative
                altInstructions[locA] = (altInstructions[locA] ?? []) + [inst]
                altInstructions[locB] = (altInstructions[locB] ?? []) + [inst]
            } else if let match = line.firstMatch(of: /(\w+) is ([+-]?\d+),([+-]?\d+) from (\w+)/), let x = Int(match.2), let y = Int(match.3) {
                // B is +17,-161 from A
                let loc = String(match.1)
                let locA = String(match.4)

                let inst = ShovelMapInstruction.offset(loc: loc, delta: Coordinate.GridDelta(x: x, y: y), a: locA)
                instructions[loc] = (instructions[loc] ?? []) + [inst]

                // add locA as an alternative
                altInstructions[locA] = (altInstructions[locA] ?? []) + [inst]
//                // we need the inverse in the opposite direction
//                let instInv = ShovelMapInstruction.offset(delta: Coordinate.GridDelta(x: -x, y: -y), a: loc)
//                altInstructions[locA] = (altInstructions[locA] ?? []) + [instInv]
            } else {
                print("What is '\(line)'?")
            }
        }

        cleanAltInstructions()
    }

    internal func cleanAltInstructions() {
        // we need to guard against any instructions that go to a dead end location
        // (ie: only appears once and never as a subject)

        // find all location names that only appear once
        var names: [String: Int] = [:]
        instructions.forEach { names[$0.key] = (names[$0.key] ?? 0) + $0.value.count }
        altInstructions.forEach { names[$0.key] = (names[$0.key] ?? 0) + $0.value.count }

        let singles = names.filter({ $0.value < 2 }).keys

        // remove any reference to a single in an alt instruction
        for single in singles {
            let instructionsToRemove = altInstructions[single] ?? []
            // now we have to find these in any other places (other than here)
            for inst in instructionsToRemove {
                print("Removing: \(inst)")

                switch inst {
                case .at(loc: _, coordinate: _):
                    print("Why is a single finding an AT? \(inst)")
                case .between(loc: let loc, a: let locA, b: let locB):
                    if loc == single {
                        print("Why is this single the subject to BETWEEN? \(inst)")
                    } else {
                        let other = (locA == single) ? locB : locA
                        altInstructions[other]?.removeAll(where: { $0 == inst })
                    }
                case .offset(loc: let loc, delta: _, a: _):
                    if loc == single {
                        print("Why is the single the subject to OFFSET? \(inst)")
                    } else {
                        instructions[loc]?.removeAll(where: { $0 == inst })
                    }
                }
            }

            altInstructions.removeValue(forKey: single)
        }
//        print(singles)
    }

    internal func dig(location: String = "SHOVEL") async throws -> Coordinate {
        try await find(location: location, queue: [])
    }

    // TODO: HERE - should we pass in a set of locations already queued up? then use that to decide which of the instructions (if multiple) to use?
    internal func find(location: String, queue: Set<ShovelMapInstruction>) async throws -> Coordinate {
        // make sure we didn't already find this along the search
        if let coordinate = await locations[location] {
            return coordinate
        }

        // find an instruction that we can use for this location
        if let instruction = pickInstruction(location: location, queue: queue) {
            return try await handle(location: location, instruction: instruction, queue: queue.union([instruction]))
        }

        print("Unknown Location: \(location)")
        throw DiggingError.unknownLocation(location)
    }

    internal func handle(location: String, instruction: ShovelMapInstruction, queue: Set<ShovelMapInstruction>) async throws -> Coordinate {
        print(instruction)

        switch instruction {
        case .at(loc: let loc, coordinate: let c):
            // direct lookup, save and return
            await MainActor.run {
                locations[loc] = c
            }
            return c

        case .between(loc: let loc, a: let locA, b: let locB):
            // locA - loc (subject) - locB

            if loc == location {
                // if the location we're looking for is the subject, go the easy route and find the other locations
                let coordA = try await find(location: locA, queue: queue.union([instruction]))
                let coordB = try await find(location: locB, queue: queue.union([instruction]))
                return between(a: coordA, b: coordB)
            } else {
                // example: if location == locA then we're really finding the offset from loc to
                //          locB and deriving locA from that (opposite) offset from loc.

                // since location is on the "outside" of a between statement, find the other outside and middle
                let otherLoc = (locA == location) ? locB : locA
                let coordLoc   = try await find(location: loc, queue: queue.union([instruction]))
                let coordOther = try await find(location: otherLoc, queue: queue.union([instruction]))

                let delta = findOffset(locA: coordLoc, locB: coordOther)
                return Coordinate(x: coordLoc.x + delta.x, y: coordLoc.y + delta.y)
            }

        case .offset(loc: let loc, delta: let delta, a: let locA):
            // loc (subject -(offset)- locA

            if loc == location {
                // the location we're looking for is the subject
                async let coordA = try await find(location: locA, queue: queue.union([instruction]))
                return try await offset(delta: delta, loc: coordA)
            } else {
                // we have the other opposite side (locA), so find loc and invert the delta from locA
                async let coordLoc = try await find(location: loc, queue: queue.union([instruction]))
                return try await offset(delta: Coordinate.GridDelta(x: -delta.x, y: -delta.y), loc: coordLoc)
            }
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

    internal func findOffset(locA: Coordinate, locB: Coordinate) -> Coordinate.GridDelta {
        return .init(x: 0, y: 0) // TODO: fill in!
    }

    internal func pickInstruction(location: String, queue: Set<ShovelMapInstruction>) -> ShovelMapInstruction? {
        var theInstructions: [ShovelMapInstruction] = []

        if let locInstructions = instructions[location]?.filter({ !queue.contains($0) }), !locInstructions.isEmpty {
            theInstructions = locInstructions
        } else if let locInstructions = altInstructions[location]?.filter({ !queue.contains($0) }), !locInstructions.isEmpty {
            theInstructions = locInstructions
        }

        guard !theInstructions.isEmpty else { return nil }

        // TODO: pick instruction NOT in queue
        // TODO: first pick any one that this location is the subject

        // first/best is AT
        let ats = theInstructions.filter {
            guard !queue.contains($0) else { return false }
            if case .at(loc: _, coordinate: _) = $0 {
                return true
            } else {
                return false
            }
        }
        if !ats.isEmpty {
            // pick one?
            return ats.first
        }

        // next best is OFFSET
        let offsets = theInstructions.filter {
            guard !queue.contains($0) else { return false }
            if case .offset(loc: _, delta: _, a: _) = $0 {
                return true
            } else {
                return false
            }
        }
        if !offsets.isEmpty {
            // pick one?
            return offsets.first
        }


        // last choice is BETWEEN
        let betweens = theInstructions.filter {
            guard !queue.contains($0) else { return false }
            if case .between(loc: _, a: _, b: _) = $0 {
                return true
            } else {
                return false
            }
        }
        if !betweens.isEmpty {
            // pick one
            return betweens.first
        }

        return nil
    }
}
