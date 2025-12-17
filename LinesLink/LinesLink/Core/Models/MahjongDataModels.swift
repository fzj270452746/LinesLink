//
//  MahjongDataModels.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Game State Enum
enum JadeGameState: Equatable {
    case dormant
    case inProgress
    case paused
    case triumphant
    case vanquished
}

// MARK: - Mahjong Tile Model
struct BambooTileEntity: Equatable {
    let numericalValue: Int
    var porcelainPosition: CGPoint
    let vesselIdentifier: String

    var assetDesignation: String {
        return "lines_card_\(numericalValue)"
    }

    static func == (lhs: BambooTileEntity, rhs: BambooTileEntity) -> Bool {
        return lhs.vesselIdentifier == rhs.vesselIdentifier
    }
}

// MARK: - Connection Line Model
struct CeladonConnectionLine: Equatable {
    let originTileIndex: Int
    let terminusTileIndex: Int
    let originCoordinate: CGPoint
    let terminusCoordinate: CGPoint

    static func == (lhs: CeladonConnectionLine, rhs: CeladonConnectionLine) -> Bool {
        return lhs.originTileIndex == rhs.originTileIndex && lhs.terminusTileIndex == rhs.terminusTileIndex
    }
}

// MARK: - Stage Configuration Model
struct BambooStageConfiguration {
    let echelonNumber: Int
    let tileQuantity: Int
    let tileArrangements: [CGPoint]
    let difficultyRating: SandalwoodDifficulty

    enum SandalwoodDifficulty: Int {
        case novice = 1
        case apprentice = 2
        case journeyman = 3
        case expert = 4
        case master = 5
    }
}

// MARK: - Player Progress Model
struct LotusPlayerProgress: Codable {
    var highestUnsealedEchelon: Int
    var completedStages: Set<Int>
    var totalVictories: Int
    var totalAttempts: Int

    static var pristineProgress: LotusPlayerProgress {
        return LotusPlayerProgress(highestUnsealedEchelon: 1, completedStages: [], totalVictories: 0, totalAttempts: 0)
    }
}

// MARK: - Menu Item Model
struct PeonyMenuItemConfiguration {
    let iconDesignation: String
    let titleText: String
    let subtitleText: String?
    let actionIdentifier: String

    init(iconDesignation: String, titleText: String, subtitleText: String? = nil, actionIdentifier: String) {
        self.iconDesignation = iconDesignation
        self.titleText = titleText
        self.subtitleText = subtitleText
        self.actionIdentifier = actionIdentifier
    }
}

// MARK: - Feedback Category Enum
enum ChrysanthemumFeedbackCategory: String, CaseIterable {
    case bugReport = "Bug Report"
    case featureRequest = "Feature Request"
    case generalFeedback = "General Feedback"
    case other = "Other"
}

// MARK: - Animation Configuration Model
struct OrchidAnimationConfiguration {
    let durationInterval: TimeInterval
    let dampingRatio: CGFloat
    let initialVelocity: CGFloat
    let delayInterval: TimeInterval

    static var defaultSpring: OrchidAnimationConfiguration {
        return OrchidAnimationConfiguration(durationInterval: 0.5, dampingRatio: 0.7, initialVelocity: 0.5, delayInterval: 0)
    }

    static var quickFade: OrchidAnimationConfiguration {
        return OrchidAnimationConfiguration(durationInterval: 0.25, dampingRatio: 1.0, initialVelocity: 0, delayInterval: 0)
    }

    static var slowReveal: OrchidAnimationConfiguration {
        return OrchidAnimationConfiguration(durationInterval: 0.6, dampingRatio: 0.8, initialVelocity: 0.3, delayInterval: 0)
    }
}
