//
//  DayEight2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/24/26.
//

import Testing

struct DayEight2026Tests {

    let day = Day8_2026()

    let sampleInput = """
        Seed: abcde
        Password start: 60
        Password length: 8
        """

    @Test func testParsing() async throws {
        let algo = try #require(Day8_2026.WordPasswordAlgo(sampleInput))
        #expect(algo.seed == "abcde")
        #expect(algo.startIndex == 60)
        #expect(algo.length == 8)
    }

    @Test func testBuildingAlgo() async throws {
        let algo = try #require(Day8_2026.WordPasswordAlgo(sampleInput))
        let answer = algo.build()
        #expect(answer == "dceacbed")
    }

    // MARK: -

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleInput) as? String)
        #expect(answer == "dceacbed")
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? String)
        #expect(answer == "nqjbhnscjqmhnqjb")
    }

//    @Test func testPartTwoWithSampleData() async throws {
//        let answer = try #require(day.partTwo(input: sampleInput) as? Int)
//        #expect(answer == 193050)
//    }
//
//    @Test func testPartTwo() async throws {
//        let answer = try await #require(day.run(part: 2) as? Int)
//        #expect(answer == 25145320)
//    }

}
