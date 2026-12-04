//
//  Day3_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/3/26.
//

import Foundation

struct Day3_2026: AdventDay {
    var year = 2026
    var dayNumber = 3
    var dayTitle = "Foggy Forest"
    var stars = 1

    enum ForestItem: String {
        case tree = "#"
        case land = "."
    }

    struct ForestSquare {
        let coordinates: [Coordinate]

        func valid(in grid: GridMap<ForestItem>) -> Bool {
            // test that all coordinates are valid in the GridMap
            let truth = coordinates.map { grid.valid(coordinate: $0) }
            guard Set(truth).count == 1 else { return false }

            // next confirm all points are trees
            let values = coordinates.map { grid.item(at: $0) }
            return Set(values).count == 1
        }
    }

    func parse(_ input: String?) -> GridMap<ForestItem> {
        let mapData: [[ForestItem]] = (input ?? "").lines().map { line in
            line.charSplit().compactMap { ForestItem(rawValue: $0) }
        }

        return GridMap(items: mapData)
    }

    func partOne(input: String?) -> Any {
        let forest = parse(input)
        let squares = findSquares(in: forest)
        return squares.count
    }

    func partTwo(input: String?) -> Any {
        let forest = parse(input)
        return 0
    }

    internal func findSquares(in forest: GridMap<ForestItem>) -> [ForestSquare] {
        var squares: [ForestSquare] = []

        let trees = forest.filter(by: { $1 == .tree })
        for tree in trees {
            var width = 1 // start with 1x1 square
            while width < (forest.width - tree.x) && width < (forest.height - tree.y) {
                let square = square(at: tree, width: width)
                if square.valid(in: forest) {
                    squares.append(square)
                }
                width += 1
            }
        }

        return squares
    }

    /// What is the square defined at the top-left coordinate of the given width?
    internal func square(at start: Coordinate, width: Int) -> ForestSquare {
        ForestSquare(coordinates: [start,                                               // top-left
                                   Coordinate(x: start.x + width, y: start.y),          // top-right
                                   Coordinate(x: start.x, y: start.y + width),          // bottom-left
                                   Coordinate(x: start.x + width, y: start.y + width)   // bottom-right
                                  ])
    }
}
