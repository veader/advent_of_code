//
//  DayTwo2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/2/26.
//

import Testing

struct DayTwo2026Tests {

    let day = Day2_2026()

    let ring = Day2_2026.DataRing("roygbv".charSplit())


    @Test func ringBufferDistance() {
        #expect(ring.current == "r")
        #expect(ring.distance(to: "o") == 1)
        #expect(ring.distance(to: "y") == 2)
        #expect(ring.distance(to: "g") == 3)
        #expect(ring.distance(to: "b") == 4)
        #expect(ring.distance(to: "v") == 5)
        #expect(ring.distance(to: "r") == 6)
    }

    @Test func ringBufferMove() {
        #expect(ring.current == "r")
        ring.move(1)
        #expect(ring.current == "o")
        ring.move(2)
        #expect(ring.current == "g")
        ring.move(3)
        #expect(ring.current == "r")
        ring.move(6)
        #expect(ring.current == "r")
    }

    @Test("Part one with sample data", arguments: [("obbvb", 16), ("roygbv", 11), ("vbgyor", 30), ("vvvvvv", 35)])
    func testPartOneWithSampleData(input: (String, Int)) async throws {
        let answer = try #require(day.partOne(input: input.0) as? Int)
        #expect(answer == input.1)
    }


    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 3672)
    }


    @Test("Part two with sample data", arguments: [("rybryb", 32), ("vrvbvg", 33), ("groovyyoyo", 55), ("roygbvroygbvroygbv", 103)])
    func testPartTwoWithSampleData(input: (String, Int)) async throws {
        let answer = try #require(day.partTwo(input: input.0) as? Int)
        #expect(answer == input.1)
    }

    @Test func testPartTwo() async throws {
        let answer = try await #require(day.run(part: 2) as? Int)
        #expect(answer == 5959)
    }
}
