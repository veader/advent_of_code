//
//  LightGridGraph.swift
//  AdventOfCode
//
//  Created by Shawn Veader on 12/18/26.
//

import Foundation

class LightGridGraph {
    /// Collection of the nodes in the graph
    var nodes: Set<Int> = []

    /// Connections (vertices) within the graph.
    /// - Note: These are directed, not bi-directional
    var connections: [Int: [Int]] = [:]

    /// Each node with the number of connections it has (incoming and outgoing)
    var connectionCounts: [Int: [Int]] = [:]

    var grid: GridMap<Int> = GridMap(width: 1, height: 1, initialValue: 0)

    init(instructions: [Day6_2026.LightInstruction]) {
        for inst in instructions {
            let origin = inst.origin
            nodes.insert(origin)
            inst.destinations.forEach { nodes.insert($0) }

            var cons = connections[origin] ?? []
            cons.append(contentsOf: inst.destinations)
            connections[origin] = cons
        }

        self.connectionCounts = buildConnectionCounts()
        if let g = buildGrid() {
            self.grid = g
        }
    }

    /// Generate a mapping of each not to it's number of connections (in/out)
    internal func buildConnectionCounts() -> [Int: [Int]] {
        var mapping: [Int: [Int]] = [:]

        for node in nodes {
            var conns: [Int] = []

            // outgoing
            let outgoing = connections[node] ?? []
            conns.append(contentsOf: outgoing)

            // incoming
            let incoming = connections.filter { (key, value) in
                value.contains(node)
            }.keys
            conns.append(contentsOf: incoming)

            mapping[node] = conns
        }

        return mapping
    }

    internal func buildGrid() -> GridMap<Int>? {
        var usedNodes: Set<Int> = []
        var arrangedNodes: [[Int]] = []

        // start with the corners
        var corners = connectionCounts.filter { $0.value.count == 2 }
        // pick one at random as our top-left (origin)
        guard let origin = corners.popFirst() else { return nil }
        usedNodes.insert(origin.key)

        // collect the inner pieces
        var inner = connectionCounts.filter { $0.value.count == 4 }

        // collect our edges (puzzle style)
        var edges = connectionCounts.filter { $0.value.count == 3 }

        // build our top edge
        var topEdge: [Int] = [origin.key]
        var looking: Int? = origin.key
        while looking != nil {
            var next: Int?

            // find the next neighbor
            if let looking {
                next = edges.first(where: { $0.value.contains(looking) })?.key
                if let next {
                    edges.removeValue(forKey: next)
                    topEdge.append(next)
                    usedNodes.insert(next)
                }
            }

            looking = next
        }
        // add the other corner
        let topRight = corners.first(where: { $0.value.contains(topEdge.last ?? -1) })
        if let topRight {
            topEdge.append(topRight.key)
            usedNodes.insert(topRight.key)
        }
        arrangedNodes.append(topEdge)

        var lastRow: [Int]? = topEdge
        var nextRow: [Int]? = []
        var lastNode: Int?

        while lastRow != nil {
            nextRow = []
            for (idx, n) in (lastRow ?? []).enumerated() {
                if idx == lastRow?.indices.first || idx == lastRow?.indices.last {
                    // our boundary pieces are in the edges
                    if let edge = edges.first(where: { $0.value.contains(n) && !usedNodes.contains($0.key) }) {
                        edges.removeValue(forKey: edge.key)
                        nextRow?.append(edge.key)
                        usedNodes.insert(edge.key)

                        lastNode = edge.key
                    // if not on the edges, also check the corners (for "bottom" row)
                    } else if let corner = corners.first(where: { $0.value.contains(n) && !usedNodes.contains($0.key) }) {
                        corners.removeValue(forKey: corner.key)
                        nextRow?.append(corner.key)
                        usedNodes.insert(corner.key)

                        lastNode = corner.key
                    }
                } else {
                    // check the inner nodes first (for most of the middle rows)
                    // find the the node that touches the one above and the one to the "left"
                    if let node = inner.first(where: { $0.value.contains(n) && $0.value.contains(lastNode ?? -1) && !usedNodes.contains($0.key) }) {
                        inner.removeValue(forKey: node.key)
                        nextRow?.append(node.key)
                        usedNodes.insert(node.key)

                        lastNode = node.key
                    // then check edges (likely when we're on the "bottom" row
                    } else if let node = edges.first(where: { $0.value.contains(n) && $0.value.contains(lastNode ?? -1) && !usedNodes.contains($0.key) }) {
                        edges.removeValue(forKey: node.key)
                        nextRow?.append(node.key)
                        usedNodes.insert(node.key)

                        lastNode = node.key
                    }
                }
            }

            if let nextRow {
                arrangedNodes.append(nextRow)
            }

            // if there is anything left to build with?
            if usedNodes.count != nodes.count {
                lastRow = nextRow
            } else {
                lastRow = nil
            }
        }


        return GridMap(items: arrangedNodes)
    }

    /// Returns a set of distances from the given node to all other nodes
    func distances(from node: Int) -> [Int: Int] {
        guard nodes.contains(node) else { return [:] }

        var depth = 1
        var depthMapping: [Int: Int] = [:]
        var nodesToInspect: Set<Int> = [node]
        var nodesInspected: Set<Int> = []

        while !nodesToInspect.isEmpty {
            var newNodes: Set<Int> = []

            for node in nodesToInspect {
                nodesInspected.insert(node)

                // where can we go from this node
                let next = connections[node] ?? []
                newNodes.formUnion(next)
                next.forEach { n in
                    if !depthMapping.keys.contains(n) {
                        depthMapping[n] = depth
                    }
                }
            }

            // filter out any nodes we've already visited (loops)
            nodesToInspect = newNodes.filter { !nodesInspected.contains($0) }
            depth += 1
        }

        // what about nodes that can't be reached?

        return depthMapping
    }
}
