//
//  OrchidSettingsViewController.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Settings Item Model
struct PlumSettingsItem {
    let titleText: String
    let iconSystemName: String
    let itemType: SettingsItemType

    enum SettingsItemType {
        case toggle(isOn: Bool, handler: (Bool) -> Void)
        case action(handler: () -> Void)
        case info(value: String)
    }
}

// MARK: - Settings View Controller
final class OrchidSettingsViewController: UIViewController, CeladonHapticFeedbackProvider {

    // MARK: - Properties
    private let headerVessel: UIView = UIView()
    private let backButton: JadeIconButton = JadeIconButton()
    private let titleLabel: UILabel = UILabel()

    private let scrollVessel: UIScrollView = UIScrollView()
    private let contentStackVessel: UIStackView = UIStackView()

    private var settingsGroups: [(title: String, items: [PlumSettingsItem])] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
        populateSettings()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    // MARK: - Setup
    private func establishFoundation() {
        view.backgroundColor = JadeColorPalette.parchmentCream

        headerVessel.backgroundColor = JadeColorPalette.moonlightWhite
        headerVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        headerVessel.layer.shadowOffset = CGSize(width: 0, height: 2)
        headerVessel.layer.shadowRadius = 8
        headerVessel.layer.shadowOpacity = 0.08
        headerVessel.translatesAutoresizingMaskIntoConstraints = false

        backButton.configureIcon(systemName: "chevron.left")
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = "Settings"
        titleLabel.font = MahjongTypography.headlineFont()
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        scrollVessel.showsVerticalScrollIndicator = false
        scrollVessel.translatesAutoresizingMaskIntoConstraints = false

        contentStackVessel.axis = .vertical
        contentStackVessel.spacing = 24
        contentStackVessel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func arrangeComponents() {
        view.addSubview(headerVessel)
        headerVessel.addSubview(backButton)
        headerVessel.addSubview(titleLabel)

        view.addSubview(scrollVessel)
        scrollVessel.addSubview(contentStackVessel)
    }

    private func configureConstraints() {
        let safeArea = view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            headerVessel.topAnchor.constraint(equalTo: view.topAnchor),
            headerVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            backButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 8),
            backButton.leadingAnchor.constraint(equalTo: headerVessel.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            backButton.bottomAnchor.constraint(equalTo: headerVessel.bottomAnchor, constant: -12),

            titleLabel.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: headerVessel.centerXAnchor),

            scrollVessel.topAnchor.constraint(equalTo: headerVessel.bottomAnchor),
            scrollVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStackVessel.topAnchor.constraint(equalTo: scrollVessel.topAnchor, constant: 24),
            contentStackVessel.leadingAnchor.constraint(equalTo: scrollVessel.leadingAnchor, constant: 20),
            contentStackVessel.trailingAnchor.constraint(equalTo: scrollVessel.trailingAnchor, constant: -20),
            contentStackVessel.bottomAnchor.constraint(equalTo: scrollVessel.bottomAnchor, constant: -40),
            contentStackVessel.widthAnchor.constraint(equalTo: scrollVessel.widthAnchor, constant: -40)
        ])
    }

    private func populateSettings() {
        let persistence = PersistenceOracle.sharedVault

        settingsGroups = [
            (
                title: "Game",
                items: [
                    PlumSettingsItem(
                        titleText: "Sound Effects",
                        iconSystemName: "speaker.wave.2.fill",
                        itemType: .toggle(isOn: persistence.isSoundEnabled) { isOn in
                            persistence.isSoundEnabled = isOn
                        }
                    ),
                    PlumSettingsItem(
                        titleText: "Haptic Feedback",
                        iconSystemName: "waveform",
                        itemType: .toggle(isOn: persistence.isHapticEnabled) { isOn in
                            persistence.isHapticEnabled = isOn
                        }
                    )
                ]
            ),
            (
                title: "Progress",
                items: [
                    PlumSettingsItem(
                        titleText: "Reset All Progress",
                        iconSystemName: "arrow.counterclockwise",
                        itemType: .action { [weak self] in
                            self?.showResetConfirmation()
                        }
                    )
                ]
            ),
            (
                title: "About",
                items: [
                    PlumSettingsItem(
                        titleText: "Version",
                        iconSystemName: "info.circle",
                        itemType: .info(value: "1.0.0")
                    ),
                    PlumSettingsItem(
                        titleText: "Developer",
                        iconSystemName: "person.circle",
                        itemType: .info(value: "Lines Link Studio")
                    )
                ]
            )
        ]

        for group in settingsGroups {
            let groupView = createSettingsGroup(title: group.title, items: group.items)
            contentStackVessel.addArrangedSubview(groupView)
        }
    }

    private func createSettingsGroup(title: String, items: [PlumSettingsItem]) -> UIView {
        let containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = title.uppercased()
        titleLabel.font = MahjongTypography.captionFont()
        titleLabel.textColor = JadeColorPalette.scrollTextGray
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let cardView = UIView()
        cardView.backgroundColor = JadeColorPalette.moonlightWhite
        cardView.layer.cornerRadius = 16
        cardView.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 8
        cardView.layer.shadowOpacity = 0.08
        cardView.translatesAutoresizingMaskIntoConstraints = false

        let itemStackView = UIStackView()
        itemStackView.axis = .vertical
        itemStackView.spacing = 0
        itemStackView.translatesAutoresizingMaskIntoConstraints = false

        containerView.addSubview(titleLabel)
        containerView.addSubview(cardView)
        cardView.addSubview(itemStackView)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 4),

            cardView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),

            itemStackView.topAnchor.constraint(equalTo: cardView.topAnchor),
            itemStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            itemStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            itemStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor)
        ])

        for (index, item) in items.enumerated() {
            let itemView = createSettingsItemView(for: item)
            itemStackView.addArrangedSubview(itemView)

            if index < items.count - 1 {
                let separator = UIView()
                separator.backgroundColor = JadeColorPalette.silkIvory
                separator.translatesAutoresizingMaskIntoConstraints = false
                itemStackView.addArrangedSubview(separator)

                NSLayoutConstraint.activate([
                    separator.heightAnchor.constraint(equalToConstant: 1),
                    separator.leadingAnchor.constraint(equalTo: itemStackView.leadingAnchor, constant: 56)
                ])
            }
        }

        return containerView
    }

    private func createSettingsItemView(for item: PlumSettingsItem) -> UIView {
        let itemView = UIView()
        itemView.translatesAutoresizingMaskIntoConstraints = false

        let iconContainer = UIView()
        iconContainer.backgroundColor = JadeColorPalette.emperorJade.withAlphaComponent(0.1)
        iconContainer.layer.cornerRadius = 8
        iconContainer.translatesAutoresizingMaskIntoConstraints = false

        let iconImageView = UIImageView()
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 16, weight: .medium)
        iconImageView.image = UIImage(systemName: item.iconSystemName, withConfiguration: iconConfig)
        iconImageView.tintColor = JadeColorPalette.emperorJade
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = item.titleText
        titleLabel.font = MahjongTypography.bodyFont()
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        itemView.addSubview(iconContainer)
        iconContainer.addSubview(iconImageView)
        itemView.addSubview(titleLabel)

        NSLayoutConstraint.activate([
            itemView.heightAnchor.constraint(equalToConstant: 56),

            iconContainer.leadingAnchor.constraint(equalTo: itemView.leadingAnchor, constant: 16),
            iconContainer.centerYAnchor.constraint(equalTo: itemView.centerYAnchor),
            iconContainer.widthAnchor.constraint(equalToConstant: 32),
            iconContainer.heightAnchor.constraint(equalToConstant: 32),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 18),
            iconImageView.heightAnchor.constraint(equalToConstant: 18),

            titleLabel.leadingAnchor.constraint(equalTo: iconContainer.trailingAnchor, constant: 12),
            titleLabel.centerYAnchor.constraint(equalTo: itemView.centerYAnchor)
        ])

        switch item.itemType {
        case .toggle(let isOn, let handler):
            let toggleSwitch = UISwitch()
            toggleSwitch.isOn = isOn
            toggleSwitch.onTintColor = JadeColorPalette.emperorJade
            toggleSwitch.addAction(UIAction { action in
                guard let switchControl = action.sender as? UISwitch else { return }
                handler(switchControl.isOn)
            }, for: .valueChanged)
            toggleSwitch.translatesAutoresizingMaskIntoConstraints = false
            itemView.addSubview(toggleSwitch)

            NSLayoutConstraint.activate([
                toggleSwitch.trailingAnchor.constraint(equalTo: itemView.trailingAnchor, constant: -16),
                toggleSwitch.centerYAnchor.constraint(equalTo: itemView.centerYAnchor)
            ])

        case .action(let handler):
            let actionButton = UIButton(type: .system)
            actionButton.setImage(UIImage(systemName: "chevron.right"), for: .normal)
            actionButton.tintColor = JadeColorPalette.scrollTextGray
            actionButton.addAction(UIAction { _ in handler() }, for: .touchUpInside)
            actionButton.translatesAutoresizingMaskIntoConstraints = false
            itemView.addSubview(actionButton)

            // Make entire row tappable
            let tapGesture = UITapGestureRecognizer(target: self, action: nil)
            tapGesture.addTarget(self, action: #selector(settingsItemTapped(_:)))
            itemView.addGestureRecognizer(tapGesture)
            itemView.isUserInteractionEnabled = true
            itemView.tag = settingsGroups.flatMap { $0.items }.firstIndex { $0.titleText == item.titleText } ?? 0

            NSLayoutConstraint.activate([
                actionButton.trailingAnchor.constraint(equalTo: itemView.trailingAnchor, constant: -16),
                actionButton.centerYAnchor.constraint(equalTo: itemView.centerYAnchor),
                actionButton.widthAnchor.constraint(equalToConstant: 24),
                actionButton.heightAnchor.constraint(equalToConstant: 24)
            ])

        case .info(let value):
            let valueLabel = UILabel()
            valueLabel.text = value
            valueLabel.font = MahjongTypography.bodyFont()
            valueLabel.textColor = JadeColorPalette.scrollTextGray
            valueLabel.translatesAutoresizingMaskIntoConstraints = false
            itemView.addSubview(valueLabel)

            NSLayoutConstraint.activate([
                valueLabel.trailingAnchor.constraint(equalTo: itemView.trailingAnchor, constant: -16),
                valueLabel.centerYAnchor.constraint(equalTo: itemView.centerYAnchor)
            ])
        }

        return itemView
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        generateSelectionVibration()
        navigationController?.popViewController(animated: true)
    }

    @objc private func settingsItemTapped(_ gesture: UITapGestureRecognizer) {
        generateSelectionVibration()
        guard let view = gesture.view else { return }

        // Find the item by searching through groups
        let allItems = settingsGroups.flatMap { $0.items }
        guard view.tag < allItems.count else { return }

        let item = allItems[view.tag]
        if case .action(let handler) = item.itemType {
            handler()
        }
    }

    private func showResetConfirmation() {
        let dialog = PorcelainDialogController(
            title: "Reset Progress?",
            message: "This will delete all your game progress including completed levels. This action cannot be undone.",
            iconSystemName: "exclamationmark.triangle.fill"
        )
        dialog.configureIconTint(JadeColorPalette.cinnabarRed)

        dialog.appendAction(OrchidDialogAction(titleText: "Reset", stylization: .destructive) { [weak self] in
            PersistenceOracle.sharedVault.resetAllProgress()
            self?.showResetSuccessDialog()
        })

        dialog.appendAction(OrchidDialogAction(titleText: "Cancel", stylization: .secondary, handler: nil))

        present(dialog, animated: true)
    }

    private func showResetSuccessDialog() {
        let dialog = PorcelainDialogController(
            title: "Progress Reset",
            message: "Your game progress has been reset. You can start fresh from Level 1.",
            iconSystemName: "checkmark.circle.fill"
        )
        dialog.configureIconTint(JadeColorPalette.emperorJade)
        dialog.appendAction(OrchidDialogAction(titleText: "OK", stylization: .primary, handler: nil))
        present(dialog, animated: true)
    }
}
