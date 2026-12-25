//
//  Day8_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/24/26.
//

import Foundation
import RegexBuilder

struct Day8_2026: AdventDay {
    var year = 2026
    var dayNumber = 8
    var dayTitle = "Word Pass"
    var stars = 1

    class WordPasswordAlgo {
        let seed: String
        let startIndex: Int
        let length: Int

        var source: String

        init?(_ input: String?) {
            var lines = (input ?? "").lines()

            let seedLine = lines.removeFirst()
            guard let seedMatch = seedLine.firstMatch(of: /Seed: (\w+)/) else { return nil }
            self.seed = String(seedMatch.1)

            let startLine = lines.removeFirst()
            guard let startMatch = startLine.firstMatch(of: /Password start: (\d+)/), let startIndex = Int(startMatch.1) else { return nil }
            self.startIndex = startIndex

            let lengthLine = lines.removeFirst()
            guard let lenMatch = lengthLine.firstMatch(of: /Password length: (\d+)/), let length = Int(lenMatch.1) else { return nil }
            self.length = length

            source = ""
        }

        func build() -> String {
            source = seed  // reset
            var idx = source.startIndex
            var len = 1

            while source.count < startIndex + length { // should we -1?
                print("\(source) - \(idx)")
                
                // pull chunk starting at idx of length idx, reverse and append
                let endIdx = source.index(idx, offsetBy: len)
                let chunk = String(source[idx..<endIdx]).reversed()
                source.append(contentsOf: chunk)

                idx = source.index(after: idx)
                len += 1
            }

            let startIdx = source.index(source.startIndex, offsetBy: startIndex - 1) // 0 index
            let endIdx = source.index(startIdx, offsetBy: length)
            let password = String(source[startIdx..<endIdx])

            return password
        }
    }

    func partOne(input: String?) -> Any {
        guard let algo = WordPasswordAlgo(input) else { return "nope" }
        let password = algo.build()
        return password
    }

    func partTwo(input: String?) -> Any {
        return 0
    }
}

