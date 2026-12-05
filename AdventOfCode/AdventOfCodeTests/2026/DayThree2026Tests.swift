//
//  DayThree2026Tests.swift
//  AdventOfCodeTests
//
//  Created by Shawn Veader on 12/3/26.
//

import Testing

struct DayThree2026Tests {

    let day = Day3_2026()

    let sample1 = """
        #...#
        .....
        .....
        .....
        #...#
        """

    let sample2 = """
        .#..#
        .....
        .....
        .#..#
        .....
        """

    let sample3 = """
        .....
        .....
        .##..
        .##..
        .....
        """

    let sample4 = """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """

    @Test func testPartOneWithSampleDataOneSquare() async throws {
        for input in [sample1, sample2, sample3, sample4] {
            let answer = try #require(day.partOne(input: input) as? Int)
            #expect(answer == 1)
        }
    }

    let sample5 = """
        #..#
        .##.
        .##.
        #..#
        """

    let sample6 = """
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """

    let sample7 = """
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
        """

    let sample8 = """
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """

    @Test func testPartOneWithSampleDataTwoSquares() async throws {
        for input in [sample5, sample6, sample7, sample8] {
            let answer = try #require(day.partOne(input: input) as? Int)
            #expect(answer == 2)
        }
    }

    @Test func testPartOneWithSampleDataFiveSquares() async throws {
        let input = """
            #.#.#
            .....
            #.#.#
            .....
            #.#.#
            """
        let answer = try #require(day.partOne(input: input) as? Int)
        #expect(answer == 5)
    }

    @Test func testPartOneWithSampleData30Squares() async throws {
        let input = """
            #####
            #####
            #####
            #####
            #####
            """
        let answer = try #require(day.partOne(input: input) as? Int)
        #expect(answer == 30)
    }

    @Test func testPartOne() async throws {
        let answer = try await #require(day.run(part: 1) as? Int)
        #expect(answer == 277)
    }

    // MARK: -

    @Test func testRotationOfSquares() async throws {
        let start = Coordinate(x: 1, y: 0)
        let squares = day.rotatedSquares(at: start, width: 4)
        let rotatedSquare = Day3_2026.ForestSquare(coordinates: [
            Coordinate(x: 1, y: 0),
            Coordinate(x: 4, y: 1),
            Coordinate(x: 3, y: 4),
            Coordinate(x: 0, y: 3),
        ])
        #expect(squares.contains(where: { $0 == rotatedSquare }))
        print(squares)
    }

    let sample9 = """
        .#...
        ....#
        .....
        #....
        ...#.
        """

    let sample10 = """
        ..#..
        .....
        #...#
        .....
        ..#..
        """

    let sample11 = """
        ....#..
        .......
        #......
        .......
        ......#
        .......
        ..#....
        """

    @Test func testPartTwoWithSampleDataOneSquare() async throws {
        for input in [sample1, sample9, sample10, sample11] {
            let answer = try #require(day.partTwo(input: input) as? Int)
            #expect(answer == 1)
        }
    }

    let sample12 = """
        #..#..#
        .......
        .......
        #..#..#
        .......
        .......
        #..#..#
        """

    let sample13 = """
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """

    @Test func testPartTwoWithSampleDataSixSquares() async throws {
        for input in [sample12, sample13] {
            let answer = try #require(day.partTwo(input: input) as? Int)
            #expect(answer == 6)
        }
    }

    @Test func testPartTwoWithSampleDataFiveSquares() async throws {
        let data = """
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """
        let answer = try #require(day.partTwo(input: data) as? Int)
        #expect(answer == 5)
    }

    @Test func testPartTwoWithSampleData() async throws {
        let data = """
            #######
            #######
            #######
            #######
            #######
            #######
            #######
            """
        let answer = try #require(day.partTwo(input: data) as? Int)
        #expect(answer == 196)
    }

    @Test func testPartTwo() async throws {
        let answer = try await #require(day.run(part: 2) as? Int)
        #expect(answer == 1103)
    }
}
