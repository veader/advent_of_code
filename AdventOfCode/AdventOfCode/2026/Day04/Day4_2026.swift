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
        print("\(lines.count) lines")

        return lines.reduce(into: 0) { result, line in
            let lineArray = line.charSplit()

            var lineSet = Set(lineArray)
            lineSet.remove("?")

            if let answer = lookup[line] {
                // we've done this one before
                // print("\(answer),\(line),lookup")
                result += answer
            } else if lineSet.count == 0 { // all ?
                // short circuit for single char patterns...
                // print("1,\(line),set=1")
                lookup[line] = 1
                result += 1
            } else if lineSet.count == 1 { // one color + ?
                // short circuit for single char + wildcard patterns...
                // print("1,\(line),set=2")
                lookup[line] = 1
                result += 1
            } else if let answer = findRepeatingPattern(lineArray) {
                // print("\(answer),\(line),pattern")
                if answer < lineSet.count { print("BOOM1!") }
                lookup[line] = answer
                result += answer
            } else {
                // print("0,\(line),none")
                result += 0
            }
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


    // MARK: - Old Approach

    internal func findRepeatingPattern(_ input: [String], prefix: [String] = [], shortest: Int = Int.max) -> Int? {
        var width = prefix.count + 1
        var prefixCopy = prefix

        while width <= input.count {
            // short circuit for saving time
            guard width < shortest else { return nil }

            // pull off the next char at end of our width (building as we go)
            let char = input[width - 1]

            if char == "?" {
                // if this char is a wildcard, we need to iterate through our choices

                // note we need to make sure a recursive solution is the shortest
                var recursiveAnswers: [String: Int] = [:]

                for code in codeChoices {
                    // first check just this set first...
                    if testPattern(prefixCopy + [code], input: input) {
                        // no need to track this since we're not digging deeper, right?
                        return width // found a match
                    }

                    // otherwise, do a recursive call looking for answers...
                    let foundShortest = recursiveAnswers.values.min() ?? shortest
                    if let answer = findRepeatingPattern(input, prefix: prefixCopy + [code], shortest: foundShortest) {
                        recursiveAnswers[code] = answer
                    }
                }

                // did we find answers? if so, pick the shortest
                let result = recursiveAnswers.min(count: 1, sortedBy: { $0.value < $1.value })
                if let lowest = result.first {
                    return lowest.value
                } else {
                    return nil
                }
            } else {
                // if we found a pattern that works, return early
                if testPattern(prefixCopy + [char], input: input) {
                    return width // found a match
                }
            }

            // keep looking...
            width += 1
            prefixCopy.append(char)

            if char == "?" { print("BOOM2!") }
        }

        // what if the whole pattern is the whole input?

        return nil // nothing found?
    }

    internal func testPattern(_ pattern: [String], input: [String]) -> Bool {
        var idx = 0
        let width = pattern.count
        
        while idx < width {
            let char = pattern[idx]
            if !match(char: char, input: input, idx: idx, width: width) {
                return false
            }

            idx += 1
        }

        return true

//        let chunks = input.chunks(ofCount: pattern.count)
//        for chunk in chunks {
//            if !match(pattern: pattern, chunk: Array(chunk)) {
//                return false // stop at first mismatch
//            }
//        }
//        return true
    }

    internal func match(pattern: [String], chunk: [String]) -> Bool {
        guard pattern != chunk else { return true } // bail early on exact match

        var idx = 0

        // only go as far as the chunk length in the testing (because the chunk doesn't have to be complete)
        while idx < chunk.count {
            // if either (or both) sides are "?" it's good
            if pattern[idx] == "?" || chunk[idx] == "?" {
                idx += 1
                continue
            } else if pattern[idx] == chunk[idx] {
                idx += 1
                continue
            } else {
                return false
            }
        }

        return true
    }
}
