//
//  DayOne2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/1/26.
//

import Testing

struct DayOne2026Tests {

    let day = Day1_2026()
    let sampleInput = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """

    @Test func parsingNumbers() async throws {
        let dict = day.parse(sampleInput)
        #expect(dict[76] == 4)
        #expect(dict[57] == 6)
        #expect(dict[43] == 5)
    }

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleInput) as? Int)
        #expect(answer == 186276)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 206750750)
    }

    @Test func testPartTwoWithSampleData() async throws {
        let answer = try #require(day.partTwo(input: sampleInput) as? Int)
        #expect(answer == 193050)
    }

    @Test func testPartTwo() async throws {
        let answer = try await #require(day.run(part: 2) as? Int)
        #expect(answer == 25145320)
    }
}
