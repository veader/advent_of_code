//
//  Day4_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/5/26.
//

import Foundation

struct Day4_2026: AdventDay {
    var year = 2026
    var dayNumber = 4
    var dayTitle = "Perilous Pier"
    var stars = 2

    let codeChoices = [
        "r", "o", "y", "g", "b", "v"
    ]

    func partOne(input: String?) -> Any {
        var lookup: [String: Int] = [:]
        let lines = (input ?? "").lines().map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }

        return lines.reduce(into: 0) { result, line in
            let answer = patternMatcher(line.charSplit())
            result += answer.count
        }
    }

    func partTwo(input: String?) -> Any {
        let lines = (input ?? "").lines().map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
        let totalInput = lines.joined()

        let answer = patternMatcher(totalInput.charSplit())
        return answer.count
    }


    // MARK: -

    internal func patternMatcher(_ input: [String]) -> [String] {
        var idx = 0
        var width = 1

        while width <= input.count {
            idx = 0
            var foundPrefix = true // hope, it's what kills ya

            while idx < width && foundPrefix != false {
                defer { idx += 1 }

                let char = input[idx]
                if char == "?" {
                    let choices = gather(input: input, idx: idx, width: width)
                    if choices.count == 1 {
                        // good - either a single color or ?
                        continue
                    } else if choices.count == 2 && choices.contains("?") {
                        // good - single color and ?
                        continue
                    } else {
                        // nope - more than 1 color here even if one is ?
                        foundPrefix = false
                    }
                } else {
                    guard match(char: char, input: input, idx: idx, width: width) else {
                        foundPrefix = false
                        break
                    }
                }
            }

            if foundPrefix {
                return Array(input.prefix(width))
                // sub any ? for a color?
            } else {
                // no match, increase width
                width += 1
            }
        }

        return [] // found nothing
    }


    /// Confirm if the given char exists at every point along the input space.
    ///
    /// - Note: Will match either the char or a wildcard (`?`)
    internal func match(char: String, input: [String], idx start: Int, width: Int) -> Bool {
        guard char != "?" else { return false }
        var idx = start

        while idx < input.count {
            let charHere = input[idx]
            guard charHere == char || charHere == "?" else {
                return false
            }
            idx += width
        }

        return true
    }

    /// Gather all chars at the index + width along the length of the input.
    ///
    /// Returned as a `Set<String>` for easy analysis.
    internal func gather(input: [String], idx start: Int, width: Int) -> Set<String> {
        var idx = start
        var result: Set<String> = []

        while idx < input.count {
            let char = input[idx]
            result.insert(char)
            idx += width
        }

        return result
    }
}
