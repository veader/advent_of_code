//
//  GridMapTests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/11/23.
//

import Testing

struct GridMapTests {

    @Test func testAddingRowBottom() async throws {
        let values = (0..<10).map { y in
            Array(repeating: "\(y)", count: 6)
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 0, y: 0) == "0")
        #expect(grid.itemAt(x: 0, y: 1) == "1")

        grid.insertRow(at: 0, value: "-")
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 11)
        #expect(grid.itemAt(x: 0, y: 0) == "-")
        #expect(grid.itemAt(x: 0, y: 1) == "0")
    }

    @Test func testAddingRowMiddle() async throws {
        let values = (0..<10).map { y in
            Array(repeating: "\(y)", count: 6)
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 0, y: 4) == "4")
        #expect(grid.itemAt(x: 0, y: 5) == "5")

        grid.insertRow(at: 5, value: "-")
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 11)
        #expect(grid.itemAt(x: 0, y: 4) == "4")
        #expect(grid.itemAt(x: 0, y: 5) == "-")
        #expect(grid.itemAt(x: 0, y: 6) == "5")
    }

    @Test func testAddingRowTop() async throws {
        let values = (0..<10).map { y in
            Array(repeating: "\(y)", count: 6)
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 0, y: 8) == "8")
        #expect(grid.itemAt(x: 0, y: 9) == "9")

        grid.insertRow(at: 10, value: "-")
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 11)
        #expect(grid.itemAt(x: 0, y: 9) == "9")
        #expect(grid.itemAt(x: 0, y: 10) == "-")
    }

    @Test func testAddingColumnFront() async throws {
        let values = (0..<10).map { y in
            (0..<6).map { "\($0)" }
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 0, y: 0) == "0")
        #expect(grid.itemAt(x: 1, y: 0) == "1")

        grid.insertColumn(at: 0, value: "|")
        #expect(grid.xBounds.count == 7)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 0, y: 0) == "|")
        #expect(grid.itemAt(x: 1, y: 0) == "0")
        #expect(grid.itemAt(x: 2, y: 0) == "1")
    }

    @Test func testAddingColumnMiddle() async throws {
        let values = (0..<10).map { y in
            (0..<6).map { "\($0)" }
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 3, y: 0) == "3")
        #expect(grid.itemAt(x: 4, y: 0) == "4")

        grid.insertColumn(at: 4, value: "|")
        #expect(grid.xBounds.count == 7)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 3, y: 0) == "3")
        #expect(grid.itemAt(x: 4, y: 0) == "|")
        #expect(grid.itemAt(x: 5, y: 0) == "4")
    }

    @Test func testAddingColumnBack() async throws {
        let values = (0..<10).map { y in
            (0..<6).map { "\($0)" }
        }

        let grid = GridMap(items: values)
        #expect(grid.xBounds.count == 6)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 4, y: 0) == "4")
        #expect(grid.itemAt(x: 5, y: 0) == "5")

        grid.insertColumn(at: 6, value: "|")
        #expect(grid.xBounds.count == 7)
        #expect(grid.yBounds.count == 10)
        #expect(grid.itemAt(x: 5, y: 0) == "5")
        #expect(grid.itemAt(x: 6, y: 0) == "|")
    }

    @Test func testGraphRotatingLeft() async throws {
        let data = [
            [1,2,3],
            [4,5,6],
            [7,8,9],
        ]

        let grid = GridMap(items: data)
        #expect(grid.itemAt(x: 0, y: 0) == 1)
        #expect(grid.itemAt(x: 2, y: 0) == 3)
        #expect(grid.itemAt(x: 0, y: 2) == 7)
        #expect(grid.itemAt(x: 2, y: 2) == 9)
//        grid.printGrid(); print("\n")

        var rotated = grid.rotatedLeft()
        #expect(rotated.itemAt(x: 0, y: 0) == 3)
        #expect(rotated.itemAt(x: 2, y: 0) == 9)
        #expect(rotated.itemAt(x: 0, y: 2) == 1)
        #expect(rotated.itemAt(x: 2, y: 2) == 7)
//        rotated.printGrid(); print("\n")

        rotated = rotated.rotatedLeft()
        #expect(rotated.itemAt(x: 0, y: 0) == 9)
        #expect(rotated.itemAt(x: 2, y: 0) == 7)
        #expect(rotated.itemAt(x: 0, y: 2) == 3)
        #expect(rotated.itemAt(x: 2, y: 2) == 1)
//        rotated.printGrid(); print("\n")

        rotated = rotated.rotatedLeft()
        #expect(rotated.itemAt(x: 0, y: 0) == 7)
        #expect(rotated.itemAt(x: 2, y: 0) == 1)
        #expect(rotated.itemAt(x: 0, y: 2) == 9)
        #expect(rotated.itemAt(x: 2, y: 2) == 3)
//        rotated.printGrid(); print("\n")
    }

    @Test func testGraphMirror() async throws {
        let data = [
            [1,2,3],
            [4,5,6],
            [7,8,9],
        ]

        let grid = GridMap(items: data)
        #expect(grid.itemAt(x: 0, y: 0) == 1)
        #expect(grid.itemAt(x: 2, y: 0) == 3)
        #expect(grid.itemAt(x: 0, y: 2) == 7)
        #expect(grid.itemAt(x: 2, y: 2) == 9)

        let mirror = grid.mirror()
        #expect(mirror.itemAt(x: 0, y: 2) == 1)
        #expect(mirror.itemAt(x: 2, y: 2) == 3)
        #expect(mirror.itemAt(x: 0, y: 0) == 7)
        #expect(mirror.itemAt(x: 2, y: 0) == 9)
    }
}
