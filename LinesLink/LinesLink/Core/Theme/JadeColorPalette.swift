//
//  JadeColorPalette.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Color Palette
struct JadeColorPalette {

    // MARK: - Primary Colors (Mahjong Theme - Green/Jade)
    static let emperorJade = UIColor(red: 0.18, green: 0.55, blue: 0.34, alpha: 1.0)
    static let celestialEmerald = UIColor(red: 0.20, green: 0.65, blue: 0.42, alpha: 1.0)
    static let bambooForest = UIColor(red: 0.25, green: 0.72, blue: 0.48, alpha: 1.0)

    // MARK: - Secondary Colors (Gold/Amber accents)
    static let imperialGold = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
    static let dynastyAmber = UIColor(red: 0.95, green: 0.75, blue: 0.25, alpha: 1.0)
    static let lotusCopper = UIColor(red: 0.72, green: 0.45, blue: 0.20, alpha: 1.0)

    // MARK: - Background Colors
    static let parchmentCream = UIColor(red: 0.98, green: 0.96, blue: 0.92, alpha: 1.0)
    static let silkIvory = UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1.0)
    static let inkWashGray = UIColor(red: 0.25, green: 0.25, blue: 0.28, alpha: 1.0)

    // MARK: - Accent Colors
    static let cinnabarRed = UIColor(red: 0.89, green: 0.26, blue: 0.20, alpha: 1.0)
    static let azuriteBlue = UIColor(red: 0.20, green: 0.40, blue: 0.65, alpha: 1.0)
    static let malachiteGreen = UIColor(red: 0.04, green: 0.52, blue: 0.40, alpha: 1.0)

    // MARK: - Line Colors
    static let connectionLine = UIColor(red: 0.85, green: 0.35, blue: 0.22, alpha: 1.0)
    static let validConnectionLine = UIColor(red: 0.20, green: 0.70, blue: 0.35, alpha: 1.0)
    static let invalidConnectionLine = UIColor(red: 0.90, green: 0.20, blue: 0.20, alpha: 1.0)

    // MARK: - Text Colors
    static let calligraphyInk = UIColor(red: 0.15, green: 0.15, blue: 0.18, alpha: 1.0)
    static let scrollTextGray = UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1.0)
    static let moonlightWhite = UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)

    // MARK: - Shadow Color
    static let shadowUmbra = UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 0.15)

    // MARK: - Gradient Colors
    static var celestialGradientColors: [CGColor] {
        return [
            UIColor(red: 0.12, green: 0.45, blue: 0.30, alpha: 1.0).cgColor,
            UIColor(red: 0.18, green: 0.55, blue: 0.38, alpha: 1.0).cgColor,
            UIColor(red: 0.22, green: 0.62, blue: 0.42, alpha: 1.0).cgColor
        ]
    }

    static var goldGradientColors: [CGColor] {
        return [
            UIColor(red: 0.80, green: 0.60, blue: 0.15, alpha: 1.0).cgColor,
            UIColor(red: 0.90, green: 0.72, blue: 0.22, alpha: 1.0).cgColor,
            UIColor(red: 0.95, green: 0.78, blue: 0.30, alpha: 1.0).cgColor
        ]
    }

    static var parchmentGradientColors: [CGColor] {
        return [
            UIColor(red: 0.96, green: 0.94, blue: 0.88, alpha: 1.0).cgColor,
            UIColor(red: 0.98, green: 0.96, blue: 0.92, alpha: 1.0).cgColor
        ]
    }

    static var darkOverlayGradientColors: [CGColor] {
        return [
            UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 0.0).cgColor,
            UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 0.6).cgColor
        ]
    }
}

// MARK: - Font Configuration
struct MahjongTypography {

    static func dynastyFont(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: weight)
    }

    static func titleFont() -> UIFont {
        return UIFont.systemFont(ofSize: 32, weight: .bold)
    }

    static func headlineFont() -> UIFont {
        return UIFont.systemFont(ofSize: 22, weight: .semibold)
    }

    static func bodyFont() -> UIFont {
        return UIFont.systemFont(ofSize: 16, weight: .regular)
    }

    static func captionFont() -> UIFont {
        return UIFont.systemFont(ofSize: 12, weight: .medium)
    }

    static func buttonFont() -> UIFont {
        return UIFont.systemFont(ofSize: 18, weight: .semibold)
    }

    static func levelNumberFont() -> UIFont {
        return UIFont.systemFont(ofSize: 24, weight: .bold)
    }
}

// MARK: - Dimension Constants
struct MahjongDimensions {
    static let standardCornerRadius: CGFloat = 16
    static let buttonCornerRadius: CGFloat = 12
    static let cardCornerRadius: CGFloat = 8
    static let dialogCornerRadius: CGFloat = 20

    static let standardPadding: CGFloat = 16
    static let compactPadding: CGFloat = 8
    static let largePadding: CGFloat = 24

    static let buttonHeight: CGFloat = 54
    static let smallButtonHeight: CGFloat = 44
    static let tileSize: CGFloat = 60

    static let shadowRadius: CGFloat = 8
    static let shadowOpacity: Float = 0.15

    static let lineWidth: CGFloat = 4.0
    static let connectionLineWidth: CGFloat = 3.0
}
