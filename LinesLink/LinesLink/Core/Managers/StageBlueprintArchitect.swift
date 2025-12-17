//
//  StageBlueprintArchitect.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Stage Blueprint Architect
final class StageBlueprintArchitect {

    // MARK: - Singleton
    static let sharedArchitect = StageBlueprintArchitect()

    // MARK: - Private Properties
    private var blueprintCache: [Int: BambooStageConfiguration] = [:]

    // MARK: - Initialization
    private init() {
        constructAllBlueprints()
    }

    // MARK: - Public Methods
    func retrieveBlueprint(for echelon: Int) -> BambooStageConfiguration? {
        return blueprintCache[echelon]
    }

    func totalEchelonCount() -> Int {
        return blueprintCache.count
    }

    // MARK: - Blueprint Construction
    private func constructAllBlueprints() {
        for echelon in 1...50 {
            blueprintCache[echelon] = fabricateConfiguration(for: echelon)
        }
    }

    private func fabricateConfiguration(for echelon: Int) -> BambooStageConfiguration {
        let tileQuantity = calculateTileQuantity(for: echelon)
        let arrangements = generateSolvableArrangement(tileCount: tileQuantity, echelon: echelon)
        let difficulty = determineDifficulty(for: echelon)

        return BambooStageConfiguration(
            echelonNumber: echelon,
            tileQuantity: tileQuantity,
            tileArrangements: arrangements,
            difficultyRating: difficulty
        )
    }

    private func calculateTileQuantity(for echelon: Int) -> Int {
        // Levels 1-7: 3-9 tiles (increasing by 1 each level)
        // Levels 8-50: 9 tiles with increasing complexity
        if echelon <= 7 {
            return echelon + 2
        }
        return 9
    }

    private func determineDifficulty(for echelon: Int) -> BambooStageConfiguration.SandalwoodDifficulty {
        switch echelon {
        case 1...10:
            return .novice
        case 11...20:
            return .apprentice
        case 21...30:
            return .journeyman
        case 31...40:
            return .expert
        default:
            return .master
        }
    }

    // MARK: - Solvable Arrangement Generation

    private func generateSolvableArrangement(tileCount: Int, echelon: Int) -> [CGPoint] {
        // Use predefined patterns that are guaranteed solvable
        let patternIndex = (echelon - 1) % predefinedPatterns(for: tileCount).count
        let basePattern = predefinedPatterns(for: tileCount)[patternIndex]

        // Apply transformations based on level
        return applyTransformation(to: basePattern, echelon: echelon)
    }

    private func predefinedPatterns(for tileCount: Int) -> [[CGPoint]] {
        switch tileCount {
        case 3:
            return [
                // Simple horizontal line - well spaced
                [CGPoint(x: 0.15, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.85, y: 0.5)],
                // Diagonal ascending - well spaced
                [CGPoint(x: 0.15, y: 0.75), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.85, y: 0.25)],
                // Triangle - well spaced
                [CGPoint(x: 0.5, y: 0.2), CGPoint(x: 0.2, y: 0.75), CGPoint(x: 0.8, y: 0.75)]
            ]
        case 4:
            return [
                // Horizontal line - guaranteed solvable
                [CGPoint(x: 0.12, y: 0.5), CGPoint(x: 0.38, y: 0.5), CGPoint(x: 0.62, y: 0.5), CGPoint(x: 0.88, y: 0.5)],
                // Diagonal path - guaranteed solvable
                [CGPoint(x: 0.15, y: 0.15), CGPoint(x: 0.38, y: 0.38), CGPoint(x: 0.62, y: 0.62), CGPoint(x: 0.85, y: 0.85)],
                // L-shape - guaranteed solvable
                [CGPoint(x: 0.15, y: 0.2), CGPoint(x: 0.15, y: 0.55), CGPoint(x: 0.5, y: 0.55), CGPoint(x: 0.85, y: 0.55)]
            ]
        case 5:
            return [
                // Diagonal path - guaranteed solvable
                [CGPoint(x: 0.12, y: 0.12), CGPoint(x: 0.32, y: 0.32), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.68, y: 0.68), CGPoint(x: 0.88, y: 0.88)],
                // Horizontal line - guaranteed solvable
                [CGPoint(x: 0.1, y: 0.5), CGPoint(x: 0.3, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.7, y: 0.5), CGPoint(x: 0.9, y: 0.5)],
                // L-shape - guaranteed solvable
                [CGPoint(x: 0.15, y: 0.15), CGPoint(x: 0.15, y: 0.42), CGPoint(x: 0.15, y: 0.7), CGPoint(x: 0.5, y: 0.7), CGPoint(x: 0.85, y: 0.7)]
            ]
        case 6:
            return [
                // Two rows snake - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.35), CGPoint(x: 0.5, y: 0.35), CGPoint(x: 0.9, y: 0.35), CGPoint(x: 0.9, y: 0.65), CGPoint(x: 0.5, y: 0.65), CGPoint(x: 0.1, y: 0.65)],
                // Horizontal then down - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.15), CGPoint(x: 0.4, y: 0.15), CGPoint(x: 0.7, y: 0.15), CGPoint(x: 0.9, y: 0.15), CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.9, y: 0.85)],
                // L-shape - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.12), CGPoint(x: 0.1, y: 0.4), CGPoint(x: 0.1, y: 0.7), CGPoint(x: 0.1, y: 0.9), CGPoint(x: 0.5, y: 0.9), CGPoint(x: 0.9, y: 0.9)]
            ]
        case 7:
            return [
                // Snake pattern - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.12, y: 0.15), CGPoint(x: 0.5, y: 0.15), CGPoint(x: 0.88, y: 0.15), CGPoint(x: 0.88, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.12, y: 0.5), CGPoint(x: 0.12, y: 0.85)],
                // Horizontal then vertical - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.2), CGPoint(x: 0.35, y: 0.2), CGPoint(x: 0.6, y: 0.2), CGPoint(x: 0.85, y: 0.2), CGPoint(x: 0.85, y: 0.5), CGPoint(x: 0.85, y: 0.7), CGPoint(x: 0.85, y: 0.9)],
                // L-shape path - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.12, y: 0.1), CGPoint(x: 0.12, y: 0.35), CGPoint(x: 0.12, y: 0.6), CGPoint(x: 0.12, y: 0.88), CGPoint(x: 0.4, y: 0.88), CGPoint(x: 0.65, y: 0.88), CGPoint(x: 0.9, y: 0.88)]
            ]
        case 8:
            return [
                // Snake 3 rows - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.15), CGPoint(x: 0.5, y: 0.15), CGPoint(x: 0.9, y: 0.15), CGPoint(x: 0.9, y: 0.45), CGPoint(x: 0.5, y: 0.45), CGPoint(x: 0.1, y: 0.45), CGPoint(x: 0.1, y: 0.75), CGPoint(x: 0.5, y: 0.75)],
                // Spiral clockwise - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.1, y: 0.1), CGPoint(x: 0.5, y: 0.1), CGPoint(x: 0.9, y: 0.1), CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.9, y: 0.9), CGPoint(x: 0.5, y: 0.9), CGPoint(x: 0.1, y: 0.9), CGPoint(x: 0.1, y: 0.5)],
                // Two columns U-shape - guaranteed solvable (wide spacing)
                [CGPoint(x: 0.2, y: 0.1), CGPoint(x: 0.2, y: 0.35), CGPoint(x: 0.2, y: 0.6), CGPoint(x: 0.2, y: 0.88), CGPoint(x: 0.8, y: 0.88), CGPoint(x: 0.8, y: 0.6), CGPoint(x: 0.8, y: 0.35), CGPoint(x: 0.8, y: 0.1)]
            ]
        case 9:
            return generateNineTilePatterns()
        default:
            return [[]]
        }
    }

    private func generateNineTilePatterns() -> [[CGPoint]] {
        // All patterns use only 3 rows (y: 0.08, 0.5, 0.92) to ensure vertical spacing
        return [
            // Snake pattern 3x3 - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.5, y: 0.08), CGPoint(x: 0.9, y: 0.08),
                CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.1, y: 0.5),
                CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.5, y: 0.92), CGPoint(x: 0.9, y: 0.92)
            ],
            // Spiral clockwise - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.5, y: 0.08), CGPoint(x: 0.9, y: 0.08),
                CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.9, y: 0.92), CGPoint(x: 0.5, y: 0.92),
                CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.1, y: 0.5), CGPoint(x: 0.5, y: 0.5)
            ],
            // Three horizontal rows snake - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.5, y: 0.08), CGPoint(x: 0.9, y: 0.08),
                CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.1, y: 0.5),
                CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.5, y: 0.92), CGPoint(x: 0.9, y: 0.92)
            ],
            // Four top + down + four bottom - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.35, y: 0.08), CGPoint(x: 0.6, y: 0.08),
                CGPoint(x: 0.9, y: 0.08), CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.9, y: 0.92),
                CGPoint(x: 0.6, y: 0.92), CGPoint(x: 0.35, y: 0.92), CGPoint(x: 0.1, y: 0.92)
            ],
            // Wide snake 4+4+1 - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.35, y: 0.08), CGPoint(x: 0.6, y: 0.08),
                CGPoint(x: 0.9, y: 0.08), CGPoint(x: 0.9, y: 0.5), CGPoint(x: 0.6, y: 0.5),
                CGPoint(x: 0.35, y: 0.5), CGPoint(x: 0.1, y: 0.5), CGPoint(x: 0.1, y: 0.92)
            ],
            // L-shape - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.1, y: 0.29), CGPoint(x: 0.1, y: 0.5),
                CGPoint(x: 0.1, y: 0.71), CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.35, y: 0.92),
                CGPoint(x: 0.55, y: 0.92), CGPoint(x: 0.75, y: 0.92), CGPoint(x: 0.9, y: 0.92)
            ],
            // U-shape - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.1, y: 0.29), CGPoint(x: 0.1, y: 0.5),
                CGPoint(x: 0.1, y: 0.71), CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.5, y: 0.92),
                CGPoint(x: 0.9, y: 0.92), CGPoint(x: 0.9, y: 0.71), CGPoint(x: 0.9, y: 0.5)
            ],
            // Snake reverse 3x3 - guaranteed solvable
            [
                CGPoint(x: 0.9, y: 0.08), CGPoint(x: 0.5, y: 0.08), CGPoint(x: 0.1, y: 0.08),
                CGPoint(x: 0.1, y: 0.5), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.9, y: 0.5),
                CGPoint(x: 0.9, y: 0.92), CGPoint(x: 0.5, y: 0.92), CGPoint(x: 0.1, y: 0.92)
            ],
            // Horizontal 4 + vertical 5 L-shape - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.35, y: 0.08), CGPoint(x: 0.6, y: 0.08),
                CGPoint(x: 0.9, y: 0.08), CGPoint(x: 0.9, y: 0.29), CGPoint(x: 0.9, y: 0.5),
                CGPoint(x: 0.9, y: 0.71), CGPoint(x: 0.9, y: 0.92), CGPoint(x: 0.5, y: 0.92)
            ],
            // Two columns U-bridge - guaranteed solvable
            [
                CGPoint(x: 0.15, y: 0.08), CGPoint(x: 0.15, y: 0.29), CGPoint(x: 0.15, y: 0.5),
                CGPoint(x: 0.15, y: 0.71), CGPoint(x: 0.15, y: 0.92), CGPoint(x: 0.5, y: 0.92),
                CGPoint(x: 0.85, y: 0.92), CGPoint(x: 0.85, y: 0.71), CGPoint(x: 0.85, y: 0.5)
            ],
            // Three columns snake - guaranteed solvable
            [
                CGPoint(x: 0.15, y: 0.08), CGPoint(x: 0.15, y: 0.5), CGPoint(x: 0.15, y: 0.92),
                CGPoint(x: 0.5, y: 0.92), CGPoint(x: 0.5, y: 0.5), CGPoint(x: 0.5, y: 0.08),
                CGPoint(x: 0.85, y: 0.08), CGPoint(x: 0.85, y: 0.5), CGPoint(x: 0.85, y: 0.92)
            ],
            // Inverted U - guaranteed solvable
            [
                CGPoint(x: 0.1, y: 0.92), CGPoint(x: 0.1, y: 0.71), CGPoint(x: 0.1, y: 0.5),
                CGPoint(x: 0.1, y: 0.29), CGPoint(x: 0.1, y: 0.08), CGPoint(x: 0.5, y: 0.08),
                CGPoint(x: 0.9, y: 0.08), CGPoint(x: 0.9, y: 0.29), CGPoint(x: 0.9, y: 0.5)
            ]
        ]
    }

    private func applyTransformation(to pattern: [CGPoint], echelon: Int) -> [CGPoint] {
        // Only use mirror transformations to avoid overlap issues from rotation
        let transformType = echelon % 4

        switch transformType {
        case 0:
            return pattern // Original
        case 1:
            return mirrorHorizontally(pattern)
        case 2:
            return mirrorVertically(pattern)
        case 3:
            // Mirror both horizontally and vertically (180 degree rotation)
            return mirrorHorizontally(mirrorVertically(pattern))
        default:
            return pattern
        }
    }

    private func mirrorHorizontally(_ pattern: [CGPoint]) -> [CGPoint] {
        return pattern.map { CGPoint(x: 1.0 - $0.x, y: $0.y) }
    }

    private func mirrorVertically(_ pattern: [CGPoint]) -> [CGPoint] {
        return pattern.map { CGPoint(x: $0.x, y: 1.0 - $0.y) }
    }
}

// MARK: - Line Intersection Validator
final class TerracottaIntersectionValidator {

    static func validateNoIntersections(lines: [CeladonConnectionLine]) -> Bool {
        for i in 0..<lines.count {
            for j in (i + 1)..<lines.count {
                if linesIntersect(lines[i], lines[j]) {
                    return false
                }
            }
        }
        return true
    }

    private static func linesIntersect(_ line1: CeladonConnectionLine, _ line2: CeladonConnectionLine) -> Bool {
        // Check if lines share an endpoint (this is allowed)
        if line1.originTileIndex == line2.originTileIndex ||
           line1.originTileIndex == line2.terminusTileIndex ||
           line1.terminusTileIndex == line2.originTileIndex ||
           line1.terminusTileIndex == line2.terminusTileIndex {
            return false
        }

        return segmentsIntersect(
            p1: line1.originCoordinate,
            p2: line1.terminusCoordinate,
            p3: line2.originCoordinate,
            p4: line2.terminusCoordinate
        )
    }

    private static func segmentsIntersect(p1: CGPoint, p2: CGPoint, p3: CGPoint, p4: CGPoint) -> Bool {
        let d1 = crossProductDirection(p3, p4, p1)
        let d2 = crossProductDirection(p3, p4, p2)
        let d3 = crossProductDirection(p1, p2, p3)
        let d4 = crossProductDirection(p1, p2, p4)

        if ((d1 > 0 && d2 < 0) || (d1 < 0 && d2 > 0)) &&
           ((d3 > 0 && d4 < 0) || (d3 < 0 && d4 > 0)) {
            return true
        }

        // Check collinear cases
        if d1 == 0 && onSegment(p3, p4, p1) { return true }
        if d2 == 0 && onSegment(p3, p4, p2) { return true }
        if d3 == 0 && onSegment(p1, p2, p3) { return true }
        if d4 == 0 && onSegment(p1, p2, p4) { return true }

        return false
    }

    private static func crossProductDirection(_ pi: CGPoint, _ pj: CGPoint, _ pk: CGPoint) -> CGFloat {
        return (pk.x - pi.x) * (pj.y - pi.y) - (pj.x - pi.x) * (pk.y - pi.y)
    }

    private static func onSegment(_ pi: CGPoint, _ pj: CGPoint, _ pk: CGPoint) -> Bool {
        let minX = min(pi.x, pj.x)
        let maxX = max(pi.x, pj.x)
        let minY = min(pi.y, pj.y)
        let maxY = max(pi.y, pj.y)

        return pk.x >= minX && pk.x <= maxX && pk.y >= minY && pk.y <= maxY
    }
}
