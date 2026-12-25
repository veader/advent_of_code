//
//  DeySeven2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/21/26.
//

import Testing

struct DeySeven2026Tests {

    let day = Day7_2026()
    let sampleInput = """
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
        """

    @Test func parsingInstructions() async throws {
        let shovelMap = await ShovelMap(input: sampleInput)
        await shovelMap.parseInput()
        let instructions = shovelMap.instructions
        
        #expect(instructions.count == 8)

        let atInst = try #require(instructions["A"]?.first)
        #expect(atInst == .at(loc: "A", coordinate: Coordinate(x: 10606, y: 13707)))

        var offsetInst = try #require(instructions["B"]?.first)
        #expect(offsetInst == .offset(loc: "B", delta: Coordinate.GridDelta(x: 17, y: -161), a: "A"))

        offsetInst = try #require(instructions["C"]?.first)
        #expect(offsetInst == .offset(loc: "C", delta: Coordinate.GridDelta(x: -91, y: 60), a: "D"))

        let betweenInst = try #require(instructions["D"]?.first)
        #expect(betweenInst == .between(loc: "D", a: "E", b: "B"))
    }

    @Test func parsingFullInstructions() async throws {
        let shovelMap = await ShovelMap(input: day.defaultInput ?? "")
        await shovelMap.parseInput()
        let instructions = shovelMap.instructions
        #expect(instructions.count == 614)
    }

    @Test func testInstructionBetween() async throws {
        let shovelMap = await ShovelMap(input: "")
        // D is between E and B
        // E = 10379,13888
        let e = Coordinate(x: 10379, y: 13888)
        // B = 10623,13546
        let b = Coordinate(x: 10623, y: 13546)
        let answer = shovelMap.between(a: e, b: b)
        #expect(answer == Coordinate(x: 10501, y: 13717))
    }

    @Test func testInstructionOffset() async throws {
        let shovelMap = await ShovelMap(input: "")
        // B is +17,-161 from A
        // A = 10606,13707
        let a = Coordinate(x: 10606, y: 13707)
        let answer = shovelMap.offset(delta: Coordinate.GridDelta(x: 17, y: -161), loc: a)
        #expect(answer == Coordinate(x: 10623, y: 13546))
    }

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(await day.partOne(input: sampleInput) as? String)
        #expect(answer == "10185,13797")
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? String)
        #expect(answer == "10495,13511")
    }

//    @Test func testPartTwoWithSampleData() async throws {
//        let answer = try #require(day.partTwo(input: sampleInput) as? Int)
//        #expect(answer == 193050)
//    }

//    @Test func testPartTwo() async throws {
//        let answer = try await #require(day.run(part: 2) as? String)
//        #expect(answer == "1,2")
//    }

}
