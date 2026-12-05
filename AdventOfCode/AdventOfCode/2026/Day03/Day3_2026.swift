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
    var stars = 2

    enum ForestItem: String {
        case tree = "#"
        case land = "."
    }

    struct ForestSquare: Equatable {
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
        let squares = findSquaresWithRotation(in: forest)
        return squares.count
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

    internal func findSquaresWithRotation(in forest: GridMap<ForestItem>) -> [ForestSquare] {
        var squares: [ForestSquare] = []

        let trees = forest.filter(by: { $1 == .tree })
        for tree in trees {
            var width = 1 // start with 1x1 square

            while width < forest.width && width < forest.height {
                let allSquares = rotatedSquares(at: tree, width: width)
                let validSquares = allSquares.filter { $0.valid(in: forest) }
                squares.append(contentsOf: validSquares)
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

    /// What are all the squares that can be derived with the top-left coordinate of the given width?
    ///
    /// - Note: This also factors in rotated squares based on "Manhattan distance" between points.
    internal func rotatedSquares(at start: Coordinate, width: Int) -> [ForestSquare] {
        var results: [ForestSquare] = []
        results.append(square(at: start, width: width)) // normal, up-right version

        // for each distance, we need to determine its "factors"
        // ie: 5: (5, 0), (4, 1), (3, 2), (2, 3), (1, 4)
        // ie: 6: (6, 0), (5, 1), (4, 2), (3, 3), (2, 4), (1, 5)
        // these will give us the x/y "travel" away from the origin
        // this feels like a big number space... 🤔

        guard width > 1 else { return results }

        // The "top-right" y (in the normal, up-right version) starts at 0. So rotations start at 1.
        let yRange = 1...(width - 1)
        for yDelta in yRange {
            let xDelta = width - yDelta

            let topLeft = start
            let topRight = Coordinate(x: start.x + xDelta, y: start.y + yDelta)
            let bottomRight = Coordinate(x: topRight.x - yDelta, y: topRight.y + xDelta)
            let bottomLeft = Coordinate(x: bottomRight.x - xDelta, y: bottomRight.y - yDelta)

            let sq = ForestSquare(coordinates: [
                topLeft,
                topRight,
                bottomRight,
                bottomLeft,
            ])

            results.append(sq)
        }

        return results
    }
}
