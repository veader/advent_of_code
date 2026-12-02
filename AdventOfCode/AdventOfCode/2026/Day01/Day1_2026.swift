//
//  Day1_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/1/26.
//

import Foundation

struct Day1_2026: AdventDay {
    var year = 2026
    var dayNumber = 1
    var dayTitle = "Secret Entrance"
    var stars = 0

    func parse(_ input: String?) -> [Int: Int] {
        let nums = (input ?? "").lines().compactMap(Int.init)

        var result: [Int: Int] = [:]
        for i in nums {
            result[i] = (result[i] ?? 0) + 1
        }
        return result
    }

    func partOne(input: String?) -> Any {
        let dict = parse(input)
        let sorted = dict.sorted(by: { $0.value > $1.value }).map({ $0.key }).prefix(3)
        return sorted.reduce(1, *)
    }

    func partTwo(input: String?) -> Any {
        return 0
    }
}

