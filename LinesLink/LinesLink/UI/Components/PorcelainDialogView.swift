//
//  PorcelainDialogView.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Dialog Action
struct OrchidDialogAction {
    let titleText: String
    let stylization: ActionStylization
    let handler: (() -> Void)?

    enum ActionStylization {
        case primary
        case secondary
        case destructive
    }
}

// MARK: - Custom Dialog Controller
class PorcelainDialogController: UIViewController {

    // MARK: - Properties
    private let overlayVeil: UIView = UIView()
    private let dialogVessel: UIView = UIView()
    private let iconEnclosure: UIView = UIView()
    private let iconImageView: UIImageView = UIImageView()
    private let titleInscription: UILabel = UILabel()
    private let messageInscription: UILabel = UILabel()
    private let actionStackVessel: UIStackView = UIStackView()

    private var dialogActions: [OrchidDialogAction] = []
    private var iconSystemName: String?
    private var iconColor: UIColor = JadeColorPalette.emperorJade

    // MARK: - Initialization
    init(title: String, message: String, iconSystemName: String? = nil) {
        super.init(nibName: nil, bundle: nil)
        self.titleInscription.text = title
        self.messageInscription.text = message
        self.iconSystemName = iconSystemName
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        executeEntranceAnimation()
    }

    // MARK: - Setup
    private func establishFoundation() {
        view.backgroundColor = .clear

        overlayVeil.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        overlayVeil.alpha = 0
        overlayVeil.translatesAutoresizingMaskIntoConstraints = false
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(overlayTapped))
        overlayVeil.addGestureRecognizer(tapGesture)

        dialogVessel.backgroundColor = JadeColorPalette.parchmentCream
        dialogVessel.layer.cornerRadius = MahjongDimensions.dialogCornerRadius
        dialogVessel.layer.shadowColor = UIColor.black.cgColor
        dialogVessel.layer.shadowOffset = CGSize(width: 0, height: 10)
        dialogVessel.layer.shadowRadius = 30
        dialogVessel.layer.shadowOpacity = 0.3
        dialogVessel.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        dialogVessel.alpha = 0
        dialogVessel.translatesAutoresizingMaskIntoConstraints = false

        iconEnclosure.backgroundColor = iconColor.withAlphaComponent(0.15)
        iconEnclosure.layer.cornerRadius = 30
        iconEnclosure.translatesAutoresizingMaskIntoConstraints = false
        iconEnclosure.isHidden = iconSystemName == nil

        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 28, weight: .medium)
        if let systemName = iconSystemName {
            iconImageView.image = UIImage(systemName: systemName, withConfiguration: symbolConfig)
        }
        iconImageView.tintColor = iconColor
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        titleInscription.font = MahjongTypography.headlineFont()
        titleInscription.textColor = JadeColorPalette.calligraphyInk
        titleInscription.textAlignment = .center
        titleInscription.numberOfLines = 0
        titleInscription.translatesAutoresizingMaskIntoConstraints = false

        messageInscription.font = MahjongTypography.bodyFont()
        messageInscription.textColor = JadeColorPalette.scrollTextGray
        messageInscription.textAlignment = .center
        messageInscription.numberOfLines = 0
        messageInscription.translatesAutoresizingMaskIntoConstraints = false

        actionStackVessel.axis = .vertical
        actionStackVessel.spacing = 12
        actionStackVessel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func arrangeComponents() {
        view.addSubview(overlayVeil)
        view.addSubview(dialogVessel)
        dialogVessel.addSubview(iconEnclosure)
        iconEnclosure.addSubview(iconImageView)
        dialogVessel.addSubview(titleInscription)
        dialogVessel.addSubview(messageInscription)
        dialogVessel.addSubview(actionStackVessel)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            overlayVeil.topAnchor.constraint(equalTo: view.topAnchor),
            overlayVeil.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayVeil.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayVeil.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            dialogVessel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            dialogVessel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            dialogVessel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 32),
            dialogVessel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -32),
            dialogVessel.widthAnchor.constraint(lessThanOrEqualToConstant: 320),

            iconEnclosure.topAnchor.constraint(equalTo: dialogVessel.topAnchor, constant: 24),
            iconEnclosure.centerXAnchor.constraint(equalTo: dialogVessel.centerXAnchor),
            iconEnclosure.widthAnchor.constraint(equalToConstant: 60),
            iconEnclosure.heightAnchor.constraint(equalToConstant: 60),

            iconImageView.centerXAnchor.constraint(equalTo: iconEnclosure.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconEnclosure.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 32),
            iconImageView.heightAnchor.constraint(equalToConstant: 32),

            titleInscription.topAnchor.constraint(equalTo: iconSystemName != nil ? iconEnclosure.bottomAnchor : dialogVessel.topAnchor, constant: iconSystemName != nil ? 16 : 24),
            titleInscription.leadingAnchor.constraint(equalTo: dialogVessel.leadingAnchor, constant: 24),
            titleInscription.trailingAnchor.constraint(equalTo: dialogVessel.trailingAnchor, constant: -24),

            messageInscription.topAnchor.constraint(equalTo: titleInscription.bottomAnchor, constant: 12),
            messageInscription.leadingAnchor.constraint(equalTo: dialogVessel.leadingAnchor, constant: 24),
            messageInscription.trailingAnchor.constraint(equalTo: dialogVessel.trailingAnchor, constant: -24),

            actionStackVessel.topAnchor.constraint(equalTo: messageInscription.bottomAnchor, constant: 24),
            actionStackVessel.leadingAnchor.constraint(equalTo: dialogVessel.leadingAnchor, constant: 24),
            actionStackVessel.trailingAnchor.constraint(equalTo: dialogVessel.trailingAnchor, constant: -24),
            actionStackVessel.bottomAnchor.constraint(equalTo: dialogVessel.bottomAnchor, constant: -24)
        ])
    }

    // MARK: - Public Methods
    func appendAction(_ action: OrchidDialogAction) {
        dialogActions.append(action)
        let button = fabricateActionButton(for: action, at: dialogActions.count - 1)
        actionStackVessel.addArrangedSubview(button)
    }

    func configureIconTint(_ color: UIColor) {
        iconColor = color
        iconEnclosure.backgroundColor = color.withAlphaComponent(0.15)
        iconImageView.tintColor = color
    }

    // MARK: - Button Factory
    private func fabricateActionButton(for action: OrchidDialogAction, at index: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.tag = index
        button.setTitle(action.titleText, for: .normal)
        button.titleLabel?.font = MahjongTypography.buttonFont()
        button.layer.cornerRadius = MahjongDimensions.buttonCornerRadius
        button.heightAnchor.constraint(equalToConstant: MahjongDimensions.buttonHeight).isActive = true
        button.addTarget(self, action: #selector(actionButtonTapped(_:)), for: .touchUpInside)

        switch action.stylization {
        case .primary:
            button.backgroundColor = JadeColorPalette.emperorJade
            button.setTitleColor(JadeColorPalette.moonlightWhite, for: .normal)
        case .secondary:
            button.backgroundColor = .clear
            button.layer.borderWidth = 2
            button.layer.borderColor = JadeColorPalette.emperorJade.cgColor
            button.setTitleColor(JadeColorPalette.emperorJade, for: .normal)
        case .destructive:
            button.backgroundColor = JadeColorPalette.cinnabarRed
            button.setTitleColor(JadeColorPalette.moonlightWhite, for: .normal)
        }

        return button
    }

    // MARK: - Actions
    @objc private func actionButtonTapped(_ sender: UIButton) {
        let action = dialogActions[sender.tag]
        executeExitAnimation {
            action.handler?()
        }
    }

    @objc private func overlayTapped() {
        // Optionally dismiss on background tap
    }

    // MARK: - Animations
    private func executeEntranceAnimation() {
        UIView.animate(withDuration: 0.3) {
            self.overlayVeil.alpha = 1
        }

        UIView.animate(withDuration: 0.5, delay: 0.1, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5) {
            self.dialogVessel.transform = .identity
            self.dialogVessel.alpha = 1
        }
    }

    private func executeExitAnimation(completion: @escaping () -> Void) {
        UIView.animate(withDuration: 0.2) {
            self.dialogVessel.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            self.dialogVessel.alpha = 0
            self.overlayVeil.alpha = 0
        } completion: { _ in
            self.dismiss(animated: false) {
                completion()
            }
        }
    }
}

// MARK: - Success Dialog
final class TriumphDialogController: PorcelainDialogController {

    init(levelNumber: Int) {
        super.init(
            title: "Level Complete!",
            message: "Congratulations! You've successfully completed Level \(levelNumber).",
            iconSystemName: "checkmark.circle.fill"
        )
        configureIconTint(JadeColorPalette.bambooForest)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Failure Dialog
final class VanquishedDialogController: PorcelainDialogController {

    init() {
        super.init(
            title: "Lines Crossed!",
            message: "The connection lines are crossing. Try a different path to connect the tiles without intersections.",
            iconSystemName: "xmark.circle.fill"
        )
        configureIconTint(JadeColorPalette.cinnabarRed)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
