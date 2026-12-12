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

    let sampleInput2 = """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """

    @Test("Finding repeatable patterns", arguments: [
        ("rgbrgbrgbr", 3),
        ("?rv", 2),
        ("o??v???y", 5),
        ("??bg?v??", 4),
        ("??b?????", 1),
        ("???", 1),
        ("vy", 2),
        ("roygbv", 6),
        ("?rr", 1),
        ("???ro?o", 2),
        ("???rr?", 1),
        ("??b?bb", 1),
        ("b?o?y??y", 3),
        ("????robv", 4),
    ])
    func testFindingRepeatablePatterns(input: (String, Int)) async throws {
        let answer = day.findRepeatingPattern(input.0.charSplit())
        #expect(answer == input.1)
    }

    @Test("Finding repeatable patterns with new algo", arguments: [
        ("rgbrgbrgbr", 3),
        ("?rv", 2),
        ("o??v???y", 5),
        ("??bg?v??", 4),
        ("??b?????", 1),
        ("???", 1),
        ("vy", 2),
        ("roygbv", 6),
        ("?rr", 1),
        ("???ro?o", 2),
        ("???rr?", 1),
        ("??b?bb", 1),
        ("b?o?y??y", 3),
        ("????robv", 4),
    ])
    func testFindingRepeatablePatternsWithNewAlgo(input: (String, Int)) async throws {
        let answer = day.patternMatcher(input.0.charSplit())
        #expect(answer.count == input.1)
    }


    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleInput) as? Int)
        #expect(answer == 16)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 8064)
    }

    @Test func testPartTwoWithSampleData() async throws {
        let answer = try #require(day.partTwo(input: sampleInput2) as? Int)
        #expect(answer == 16)
    }

    @Test func testPartTwo() async throws {
        let answer = try await #require(day.run(part: 2) as? Int)
        #expect(answer == 1640)
    }

}
