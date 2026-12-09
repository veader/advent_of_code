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
    var stars = 0

    let codeChoices = [
        "r", "o", "y", "g", "b", "v"
    ]

    func partOne(input: String?) -> Any {
        var lookup: [String: Int] = [:]
        let lines = (input ?? "").split(separator: "\n").map(String.init)
        print("\(lines.count) lines")

        return lines.reduce(into: 0) { result, line in
            let lineArray = line.charSplit()
            let lineSet = Set(lineArray)

            if let answer = lookup[line] {
                // we've done this one before
                print("\(answer),\(line),lookup")
                // print("Lookup of size \(answer) for '\(line)'")
                result += answer
            } else if lineSet.count == 1 {
                // short circuit for single char patterns...
                print("1,\(line),set=1")
                // print("Determined size 1 for '\(line)'")
                lookup[line] = 1
                result += 1
            } else if lineSet.count == 2 && lineSet.contains("?") {
                // short circuit for single char + wildcard patterns...
                print("1,\(line),set=2")
                // print("Determined size 1 for '\(line)'")
                lookup[line] = 1
                result += 1
            } else if let answer = findRepeatingPattern(lineArray) {
                print("\(answer),\(line),pattern")
                // print("Found pattern of size \(answer) for '\(line)'")
                lookup[line] = answer
                result += answer
            } else {
                print("0,\(line),none")
                // print("**** Unable to find a pattern for '\(line)'")
                result += 0
            }
        }
    }

    func partTwo(input: String?) -> Any {
        return 0
    }


    // MARK: -

    internal func findRepeatingPattern(_ input: [String], prefix: [String] = [], shortest: Int = Int.max) -> Int? {
        var width = prefix.count + 1
        var prefixCopy = prefix

        while width <= input.count {
            // short circuit for saving time
            guard width <= shortest else { return nil }

            // pull off the next char at end of our width (building as we go)
            let char = input[width - 1]

            if char == "?" {
                // if this char is a wildcard, we need to iterate through our choices

                // note we need to make sure a recursive solution is the shortest
                var recursiveAnswers: [String: Int] = [:]

//                print("Recursive search:... \((prefixCopy + ["?"]).joined())")
                for code in codeChoices {
//                    print("\tTrying \(code)...")
                    // first check just this set first...
                    if testPattern(prefixCopy + [code], input: input) {
//                        print("Found pattern \((prefixCopy + [code]).joined()) for \(input.joined())")
                        // no need to track this since we're not digging deeper, right?
                        return width // found a match
                    }

                    // otherwise, do a recursive call looking for answers...
                    let foundShortest = recursiveAnswers.values.min() ?? shortest
                    if let answer = findRepeatingPattern(input, prefix: prefixCopy + [code], shortest: foundShortest) {
//                        print("** Recursive answer: \(answer)")
                        recursiveAnswers[code] = answer
                    } else {
//                        print("\t- nope")
                    }
                }

                // did we find answers? if so, pick the shortest
                let result = recursiveAnswers.min(count: 1, sortedBy: { $0.value < $1.value })
                if let lowest = result.first {
                    return lowest.value
                }
            } else {
                // if we found a pattern that works, return early
                if testPattern(prefixCopy + [char], input: input) {
//                    print("Found pattern \((prefixCopy + [char]).joined()) for \(input.joined())")
                    return width // found a match
                }
            }

            // keep looking...
            width += 1
            prefixCopy.append(char)
        }

        // what if the whole pattern is the whole input?

        return nil // nothing found?
    }

    internal func testPattern(_ pattern: [String], input: [String]) -> Bool {
        let chunks = input.chunks(ofCount: pattern.count)
        for chunk in chunks {
            if !match(pattern: pattern, chunk: Array(chunk)) {
                return false // stop at first mismatch
            }
        }
        return true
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
