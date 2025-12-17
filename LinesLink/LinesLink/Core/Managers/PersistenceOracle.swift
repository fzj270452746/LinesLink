//
//  PersistenceOracle.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import Foundation

// MARK: - Persistence Manager
final class PersistenceOracle {

    // MARK: - Singleton
    static let sharedVault = PersistenceOracle()

    // MARK: - Constants
    private enum ScrollKeys: String {
        case playerProgress = "LotusPlayerProgressKey"
        case soundEnabled = "CeladonSoundEnabledKey"
        case hapticEnabled = "BambooHapticEnabledKey"
        case hasSeenTutorial = "JadeHasSeenTutorialKey"
    }

    // MARK: - Private Properties
    private let userDefaultsVessel: UserDefaults

    // MARK: - Initialization
    private init(userDefaults: UserDefaults = .standard) {
        self.userDefaultsVessel = userDefaults
    }

    // MARK: - Player Progress Methods
    func retrievePlayerProgress() -> LotusPlayerProgress {
        guard let encodedData = userDefaultsVessel.data(forKey: ScrollKeys.playerProgress.rawValue),
              let progress = try? JSONDecoder().decode(LotusPlayerProgress.self, from: encodedData) else {
            return LotusPlayerProgress.pristineProgress
        }
        return progress
    }

    func preservePlayerProgress(_ progress: LotusPlayerProgress) {
        guard let encodedData = try? JSONEncoder().encode(progress) else { return }
        userDefaultsVessel.set(encodedData, forKey: ScrollKeys.playerProgress.rawValue)
    }

    func markStageAsConquered(_ echelonNumber: Int) {
        var currentProgress = retrievePlayerProgress()
        currentProgress.completedStages.insert(echelonNumber)
        if echelonNumber >= currentProgress.highestUnsealedEchelon {
            currentProgress.highestUnsealedEchelon = min(echelonNumber + 1, 50)
        }
        currentProgress.totalVictories += 1
        preservePlayerProgress(currentProgress)
    }

    func incrementAttemptCounter() {
        var currentProgress = retrievePlayerProgress()
        currentProgress.totalAttempts += 1
        preservePlayerProgress(currentProgress)
    }

    func isStageUnsealed(_ echelonNumber: Int) -> Bool {
        let progress = retrievePlayerProgress()
        return echelonNumber <= progress.highestUnsealedEchelon
    }

    func resetAllProgress() {
        preservePlayerProgress(LotusPlayerProgress.pristineProgress)
    }

    // MARK: - Settings Methods
    var isSoundEnabled: Bool {
        get {
            if userDefaultsVessel.object(forKey: ScrollKeys.soundEnabled.rawValue) == nil {
                return true
            }
            return userDefaultsVessel.bool(forKey: ScrollKeys.soundEnabled.rawValue)
        }
        set {
            userDefaultsVessel.set(newValue, forKey: ScrollKeys.soundEnabled.rawValue)
        }
    }

    var isHapticEnabled: Bool {
        get {
            if userDefaultsVessel.object(forKey: ScrollKeys.hapticEnabled.rawValue) == nil {
                return true
            }
            return userDefaultsVessel.bool(forKey: ScrollKeys.hapticEnabled.rawValue)
        }
        set {
            userDefaultsVessel.set(newValue, forKey: ScrollKeys.hapticEnabled.rawValue)
        }
    }

    var hasWitnessedTutorial: Bool {
        get {
            return userDefaultsVessel.bool(forKey: ScrollKeys.hasSeenTutorial.rawValue)
        }
        set {
            userDefaultsVessel.set(newValue, forKey: ScrollKeys.hasSeenTutorial.rawValue)
        }
    }
}
