//
//  MahjongArchitectureProtocols.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Coordinator Protocol
protocol VesselCoordinatable: AnyObject {
    var infantNavigator: UINavigationController? { get set }
    func embarkJourney()
}

// MARK: - View Model Protocol
protocol CeramicViewModelBindable {
    associatedtype InputSignal
    associatedtype OutputSignal

    func metamorphoseInput(_ signal: InputSignal)
    var outputConduit: ((OutputSignal) -> Void)? { get set }
}

// MARK: - Reusable View Protocol
protocol TerracottaReusableView {
    static var vesselIdentifier: String { get }
}

extension TerracottaReusableView {
    static var vesselIdentifier: String {
        return String(describing: self)
    }
}

// MARK: - Level Data Source Protocol
protocol JadeStageDataSource: AnyObject {
    func quantityOfStages() -> Int
    func stageConfiguration(at echelon: Int) -> BambooStageConfiguration?
    func isStageUnsealed(at echelon: Int) -> Bool
}

// MARK: - Game State Protocol
protocol PorcelainGameStateObserver: AnyObject {
    func gameStateTransmuted(to newState: JadeGameState)
    func connectionEstablished(from origin: Int, to terminus: Int)
    func validationCompleted(isVictorious: Bool)
}

// MARK: - Dialog Presenter Protocol
protocol LacquerDialogPresentable: AnyObject {
    func manifestDialog(_ dialog: UIViewController, animated: Bool, completion: (() -> Void)?)
    func concealDialog(animated: Bool, completion: (() -> Void)?)
}

extension LacquerDialogPresentable where Self: UIViewController {
    func manifestDialog(_ dialog: UIViewController, animated: Bool = true, completion: (() -> Void)? = nil) {
        present(dialog, animated: animated, completion: completion)
    }

    func concealDialog(animated: Bool = true, completion: (() -> Void)? = nil) {
        dismiss(animated: animated, completion: completion)
    }
}

// MARK: - Haptic Feedback Protocol
protocol CeladonHapticFeedbackProvider {
    func generateSelectionVibration()
    func generateSuccessVibration()
    func generateErrorVibration()
}

extension CeladonHapticFeedbackProvider {
    func generateSelectionVibration() {
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
    }

    func generateSuccessVibration() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    func generateErrorVibration() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.error)
    }
}

// MARK: - Animation Protocol
protocol IvoryAnimationOrchestrator {
    func executeSpringAnimation(duration: TimeInterval, animations: @escaping () -> Void, completion: ((Bool) -> Void)?)
    func executeFadeAnimation(duration: TimeInterval, animations: @escaping () -> Void, completion: ((Bool) -> Void)?)
}

extension IvoryAnimationOrchestrator {
    func executeSpringAnimation(duration: TimeInterval = 0.5, animations: @escaping () -> Void, completion: ((Bool) -> Void)? = nil) {
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseInOut, animations: animations, completion: completion)
    }

    func executeFadeAnimation(duration: TimeInterval = 0.3, animations: @escaping () -> Void, completion: ((Bool) -> Void)? = nil) {
        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseInOut, animations: animations, completion: completion)
    }
}
