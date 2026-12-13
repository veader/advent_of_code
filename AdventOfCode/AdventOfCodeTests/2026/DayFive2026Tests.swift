//
//  DayFive2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/12/26.
//

import Testing

struct DayFive2026Tests {

    let day = Day5_2026()

    let sampleData = "[9] [*9] [/2] [1->9] [oct] [bksp]"

    @Test("Parsing microwave instructions", arguments: [
        ("[9]", Day5_2026.MicrowaveInstruction.append(9)),
        ("[*9]", .multiply(9)),
        ("[/2]", .divide(2)),
        ("[1->9]", .replace(1,9)),
        ("[oct]", .octal),
        ("[bksp]", .backspace),
        ("oct", nil),
        ("[99]", .append(99)),
    ])
    func testParsingMicrowaveInstructions(input: (String, Day5_2026.MicrowaveInstruction?)) async throws {
        let instruction = Day5_2026.MicrowaveInstruction.parse(input.0)
        #expect(instruction == input.1)
    }

    @Test func testParsingInput() async throws {
        let instructions = day.parse(sampleData)
        #expect(instructions.count == 6)
    }

    @Test("Pressing buttons", arguments: [
        ("[3]", 0, 3),
        ("[3]", 3, 33),
        ("[*11]", 0, 0),
        ("[*11]", 123, 1353),
    ])
    func testPressingButtons(input: (String, Int, Int)) async throws {
        let instruction = try #require(Day5_2026.MicrowaveInstruction.parse(input.0))
        let answer = instruction.apply(to: input.1)
        #expect(answer == input.2)
    }

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleData) as? Int)
        #expect(answer == 4268)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 19096)
    }

//    @Test func testPartTwoWithSampleData(input: (String, Int)) async throws {
//        let answer = try #require(day.partTwo(input: input.0) as? Int)
//        #expect(answer == input.1)
//    }
//
//    @Test func testPartTwo() async throws {
//        let answer = try await #require(day.run(part: 2) as? Int)
//        #expect(answer == 5959)
//    }

}
