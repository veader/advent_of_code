//
//  DayFour2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/5/26.
//

import Testing

struct DayFour2026Tests {

    let day = Day4_2026()

    let sampleInput = """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """

    @Test("Finding repeatable patterns", arguments: [
        ("rgbrgbrgbr", 3),
        ("?rv", 2),
        ("o??v???y", 5),
        ("??bg?v??", 4),
        ("??b?????", 1),
        ("???", 1),
        ("vy", 2),
    ])
    func testFindingRepeatablePatterns(input: (String, Int)) async throws {
        let answer = day.findRepeatingPattern(input.0.charSplit())
        #expect(answer == input.1)
    }

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleInput) as? Int)
        #expect(answer == 16)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 8060)
        // 7236 is too low
        // 8060 is too low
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
