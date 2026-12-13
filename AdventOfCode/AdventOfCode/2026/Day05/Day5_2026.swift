//
//  Day5_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/12/26.
//

import Foundation
import RegexBuilder

struct Day5_2026: AdventDay {
    var year = 2026
    var dayNumber = 5
    var dayTitle = "Rhythmic Factory"
    var stars = 2

    enum MicrowaveInstruction: Equatable, CustomDebugStringConvertible {
        /// [A]
        case append(Int)
        /// [*A]
        case multiply(Int)
        /// [/A]
        case divide(Int)
        /// [A->B]
        case replace(Int, Int)
        /// [oct]
        case octal
        /// [bksp]
        case backspace

        var debugDescription: String {
            switch self {
            case .append(let a):
                "[\(a)]"
            case .multiply(let a):
                "[*\(a)]"
            case .divide(let a):
                "[/\(a)]"
            case .replace(let a, let b):
                "[\(a)->\(b)]"
            case .octal:
                "[oct]"
            case .backspace:
                "[bksp]"
            }
        }

        static func parse(_ input: String) -> MicrowaveInstruction? {
            if let match = input.firstMatch(of: /\[(\d+)\]/), let num = Int(match.1) {
                append(num)
            } else if let match = input.firstMatch(of: /\[\*(\d+)\]/), let num = Int(match.1) {
                multiply(num)
            } else if let match = input.firstMatch(of: /\[\/(\d+)\]/), let num = Int(match.1) {
                divide(num)
            } else if let match = input.firstMatch(of: /\[(\d+)\-\>(\d+)\]/), let numA = Int(match.1), let numB = Int(match.2) {
                replace(numA, numB)
            } else if input == "[oct]" {
                octal
            } else if input == "[bksp]" {
                backspace
            } else {
                nil
            }
        }

        func apply(to num: Int) -> Int {
            switch self {
            case .append(let a):
                if num == 0 {
                    return a
                } else {
                    return Int("\(num)\(a)") ?? 0
                }
            case .multiply(let a):
                return num * a
            case .divide(let a):
                return Int(num / a) // floor?
            case .replace(let a, let b):
                let str = "\(num)".replacingOccurrences(of: "\(a)", with: "\(b)")
                return Int(str) ?? 0
            case .octal:
                let oct = String(num, radix: 8)
                return Int(oct) ?? 0
            case .backspace:
                var str = "\(num)"
                str = String(str.dropLast(1))
                return Int(str) ?? 0
            }
        }
    }

    func parse(_ input: String?) -> [MicrowaveInstruction] {
        (input ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: " ")
            .compactMap { MicrowaveInstruction.parse(String($0)) }
    }

    func partOne(input: String?) -> Any {
        let instructions = parse(input)
        let answers = combinationValues(instructions: instructions, presses: 3)
        return answers.keys.reduce(0, +)
    }

    func partTwo(input: String?) -> Any {
        let instructions = parse(input)
        let answers = largeCombos(instructions: instructions)
        return answers.reduce(0, +)
    }

    typealias MicrowaveInstructionHash = [Int: [MicrowaveInstruction]]

    internal func combinationValues(instructions: [MicrowaveInstruction], presses: Int) -> MicrowaveInstructionHash {
        var results: MicrowaveInstructionHash = [:]

        let combos = combinations(instructions: instructions, count: presses)
        for combo in combos {
            var answer = 0
            for i in combo {
                answer = i.apply(to: answer)
            }

//            print("\(combo.map({ $0.debugDescription }).joined()) = \(answer)")

            // TODO: Do we need to find the shortest path?
            if !results.keys.contains(answer) {
                results[answer] = combo
            }
        }

//        for (answer,combo) in results.sorted(by: { $0.key < $1.key }) {
//            print("\(answer): \(combo.map({ $0.debugDescription }).joined())")
//        }
        return results
    }

    internal func combinations(instructions: [MicrowaveInstruction], count: Int) -> [[MicrowaveInstruction]] {
        var combinations: [[MicrowaveInstruction]] = []
        var loopCombos: [[MicrowaveInstruction]] = [[]] // start with empty combo

        while !loopCombos.isEmpty {
            var newCombos: [[MicrowaveInstruction]] = []

            for combo in loopCombos {
                combinations.append(combo)
                guard combo.count < count else { continue }

                for i in instructions {
                    newCombos.append(combo + [i])
                }
            }

            loopCombos = newCombos
        }

        return combinations
    }

    internal func largeCombos(instructions: [MicrowaveInstruction]) -> Set<Int> {
        var results: Set<Int> = []
        var loopValues: Set<Int> = [0]

        while !loopValues.isEmpty {
            var newValues: Set<Int> = []

            for value in loopValues {
                // display maxes out at 4
                guard value < 10_000, !results.contains(value) else { continue }

                // save this value, if we don't already have it
                results.insert(value)

                for i in instructions {
                    let answer = i.apply(to: value)
                    newValues.insert(answer)
                }
            }

            loopValues = newValues
        }

        return results
    }
}
