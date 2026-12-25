//
//  Day7_2026.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/20/26.
//

import Foundation
import RegexBuilder

struct Day7_2026: AdventDay {
    var year = 2026
    var dayNumber = 7
    var dayTitle = "Lava Flows"
    var stars = 1


    func partOne(input: String?) async -> Any {
        do {
            let shovelMap = await ShovelMap(input: input ?? "")
            await shovelMap.parseInput()
            let answer = try await shovelMap.dig()
            return "\(answer.x),\(answer.y)"
        } catch {
            return "0,0"
        }
    }

    func partTwo(input: String?) async -> Any {
        do {
            let shovelMap = await ShovelMap(input: input ?? "")
            await shovelMap.parseInput()
            let answer = try await shovelMap.dig(location: "X")
            return "\(answer.x),\(answer.y)"
        } catch {
            print("Error: \(error.localizedDescription)")
            return "0,0"
        }
    }
}

