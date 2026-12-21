//
//  DaySix2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/14/26.
//

import Testing

struct DaySix2026Tests {
    let day = Day6_2026()

    let sampleInput = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """

    let sampleInput2 = """
        118-1112
        1359-491,1083,1412
        1208-814
        187-888
        1271-716,571,462
        954-167,1108,1165
        1488-606,1603
        362-310,181
        1583-1428,1035,786
        128-407,206,904
        996-115,1328,499
        966-564,78
        270-1676,520
        763-279
        794-202,1299
        1262-6
        """

    @Test func parsingInstructions() async throws {
        var answer = try #require(Day6_2026.LightInstruction("7-8"))
        #expect(answer.origin == 7)
        #expect(answer.destinations == [8])

        answer = try #require(Day6_2026.LightInstruction("6-9,8"))
        #expect(answer.origin == 6)
        #expect(answer.destinations == [9,8])

        answer = try #require(Day6_2026.LightInstruction("1359-491,1083,1412"))
        #expect(answer.origin == 1359)
        #expect(answer.destinations == [491, 1083, 1412])

        let instructions = day.parse(sampleInput)
        #expect(instructions.count == 7)
    }

    @Test func parseInstructions2() async throws {
        let instructions = day.parse(sampleInput2)
        #expect(instructions.count == 16)
    }

    @Test func buildingGraph() async throws {
        let instructions = day.parse(sampleInput)
        let graph = LightGridGraph(instructions: instructions)
        #expect(graph.nodes.count == 9)
        #expect(graph.connections[1] == [4, 6])
    }

    @Test func depthMappingInGraph() async throws {
        let instructions = day.parse(sampleInput)
        let graph = LightGridGraph(instructions: instructions)

        let depths = graph.distances(from: 6)
        #expect(depths[8] == 1)
        #expect(depths[9] == 1)

        #expect(depths[2] == 2)
        #expect(depths[3] == 2)
        #expect(depths[4] == 2)

        #expect(depths[1] == 3)
    }

    @Test func connectionMapping() async throws {
        let instructions = day.parse(sampleInput)
        let graph = LightGridGraph(instructions: instructions)

        // corners
        #expect(graph.connectionCounts[2]?.count == 2)
        #expect(graph.connectionCounts[3]?.count == 2)
        #expect(graph.connectionCounts[4]?.count == 2)
        #expect(graph.connectionCounts[7]?.count == 2)
        // edges
        #expect(graph.connectionCounts[1]?.count == 3)
        #expect(graph.connectionCounts[5]?.count == 3)
        #expect(graph.connectionCounts[8]?.count == 3)
        #expect(graph.connectionCounts[9]?.count == 3)
        // inside
        #expect(graph.connectionCounts[6]?.count == 4)
    }

    @Test func checkBoundariesOfRealData() async throws {
        let instructions = day.parse(day.defaultInput)
        let graph = LightGridGraph(instructions: instructions)

        let corners = graph.connectionCounts.filter { $0.value.count == 2 }
        #expect(corners.keys.count == 4)

        let edges = graph.connectionCounts.filter { $0.value.count == 3 }
        #expect(edges.keys.count == 156)

        let inner = graph.connectionCounts.filter { $0.value.count == 4 }
        #expect(inner.keys.count == 1521)
    }

    @Test func checkGridConstruction() async throws {
        let instructions = day.parse(sampleInput)
        let graph = LightGridGraph(instructions: instructions)

        graph.grid.printGrid()
    }

    @Test func checkGridConstructionFull() async throws {
        let instructions = day.parse(day.defaultInput)
        let graph = LightGridGraph(instructions: instructions)

//        print("Height: \(graph.grid.height)")
//        print("Width: \(graph.grid.width)")

        let corners = graph.connectionCounts.filter { $0.value.count == 2 }
        #expect(corners.keys.count == 4)
        print("Corners: \(corners.keys)")

//        printData(graph: graph)
    }


    // MARK: -

    @Test func testPartOneWithSampleData() async throws {
        let answer = try #require(day.partOne(input: sampleInput) as? Int)
        #expect(answer == 6)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 1533)
    }

    // these two are unreliable.. :/
    @Test func testPartTwoWithSampleData() async throws {
        let instructions = day.parse(sampleInput)
        let graph = LightGridGraph(instructions: instructions)

        let newOne = Coordinate(x: 11, y: 20)
        let newTwo = Coordinate(x: 10, y: 22)
        let newThree = Coordinate(x: 12, y: 20)
        let grid = day.matchPosition(grid: graph.grid, one: newOne, two: newTwo, three: newThree)
        grid.printGrid()

        let one = try #require(grid.coordinate(for: 1))
        let offset = newOne.delta(to: one)

        let seven = try #require(grid.coordinate(for: 7))
        let movedSeven = seven.moving(xOffset: offset.x, yOffset: offset.y)
        #expect(movedSeven == Coordinate(x: 12, y: 22))
    }

    @Test func testPartTwo() async throws {
        let answer = try await #require(day.run(part: 2) as? Coordinate)
        #expect(answer == Coordinate(x: 44, y: 37))
    }
}
