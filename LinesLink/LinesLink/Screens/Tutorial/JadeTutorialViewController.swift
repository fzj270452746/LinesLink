//
//  JadeTutorialViewController.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Tutorial Page Model
struct WillowTutorialPage {
    let titleText: String
    let descriptionText: String
    let iconSystemName: String
    let iconColor: UIColor
}

// MARK: - Tutorial View Controller
final class JadeTutorialViewController: UIViewController, CeladonHapticFeedbackProvider {

    // MARK: - Properties
    private let headerVessel: UIView = UIView()
    private let backButton: JadeIconButton = JadeIconButton()
    private let titleLabel: UILabel = UILabel()

    private let scrollVessel: UIScrollView = UIScrollView()
    private let contentStackVessel: UIStackView = UIStackView()

    private var tutorialPages: [WillowTutorialPage] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
        populateTutorialContent()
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

        titleLabel.text = "How to Play"
        titleLabel.font = MahjongTypography.headlineFont()
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        scrollVessel.showsVerticalScrollIndicator = false
        scrollVessel.translatesAutoresizingMaskIntoConstraints = false

        contentStackVessel.axis = .vertical
        contentStackVessel.spacing = 20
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

    private func populateTutorialContent() {
        tutorialPages = [
            WillowTutorialPage(
                titleText: "Game Objective",
                descriptionText: "Connect all bamboo tiles in numerical order, from 1 to the highest number. Your goal is to draw lines that link each tile to the next without any crossings.",
                iconSystemName: "target",
                iconColor: JadeColorPalette.emperorJade
            ),
            WillowTutorialPage(
                titleText: "Start with Tile 1",
                descriptionText: "Always begin by tapping the tile with number 1. This will be your starting point for the connection chain.",
                iconSystemName: "1.circle.fill",
                iconColor: JadeColorPalette.azuriteBlue
            ),
            WillowTutorialPage(
                titleText: "Connect in Order",
                descriptionText: "After selecting tile 1, tap tile 2 to create a connection. Continue tapping tiles in ascending order (3, 4, 5...) until all tiles are connected.",
                iconSystemName: "arrow.right.circle.fill",
                iconColor: JadeColorPalette.malachiteGreen
            ),
            WillowTutorialPage(
                titleText: "Avoid Crossings",
                descriptionText: "The key challenge is to connect all tiles without having any lines cross each other. Plan your path carefully!",
                iconSystemName: "xmark.circle.fill",
                iconColor: JadeColorPalette.cinnabarRed
            ),
            WillowTutorialPage(
                titleText: "Use Undo",
                descriptionText: "Made a mistake? Use the Undo button to remove your last connection and try a different path.",
                iconSystemName: "arrow.uturn.backward.circle.fill",
                iconColor: JadeColorPalette.dynastyAmber
            ),
            WillowTutorialPage(
                titleText: "Verify Solution",
                descriptionText: "Once all tiles are connected, tap 'Check Solution' to verify. If lines don't cross, you win! If they do, try again with a different approach.",
                iconSystemName: "checkmark.circle.fill",
                iconColor: JadeColorPalette.emperorJade
            ),
            WillowTutorialPage(
                titleText: "Progress & Levels",
                descriptionText: "Complete levels to unlock new challenges. There are 50 levels with increasing difficulty. Each level is designed to have at least one valid solution.",
                iconSystemName: "star.circle.fill",
                iconColor: JadeColorPalette.imperialGold
            )
        ]

        for (index, page) in tutorialPages.enumerated() {
            let cardView = createTutorialCard(for: page, at: index)
            contentStackVessel.addArrangedSubview(cardView)
        }
    }

    private func createTutorialCard(for page: WillowTutorialPage, at index: Int) -> UIView {
        let cardView = UIView()
        cardView.backgroundColor = JadeColorPalette.moonlightWhite
        cardView.layer.cornerRadius = 16
        cardView.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 8
        cardView.layer.shadowOpacity = 0.08
        cardView.translatesAutoresizingMaskIntoConstraints = false

        let stepNumberView = UIView()
        stepNumberView.backgroundColor = JadeColorPalette.emperorJade.withAlphaComponent(0.1)
        stepNumberView.layer.cornerRadius = 16
        stepNumberView.translatesAutoresizingMaskIntoConstraints = false

        let stepNumberLabel = UILabel()
        stepNumberLabel.text = "\(index + 1)"
        stepNumberLabel.font = MahjongTypography.dynastyFont(size: 16, weight: .bold)
        stepNumberLabel.textColor = JadeColorPalette.emperorJade
        stepNumberLabel.textAlignment = .center
        stepNumberLabel.translatesAutoresizingMaskIntoConstraints = false

        let iconContainer = UIView()
        iconContainer.backgroundColor = page.iconColor.withAlphaComponent(0.12)
        iconContainer.layer.cornerRadius = 25
        iconContainer.translatesAutoresizingMaskIntoConstraints = false

        let iconImageView = UIImageView()
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium)
        iconImageView.image = UIImage(systemName: page.iconSystemName, withConfiguration: iconConfig)
        iconImageView.tintColor = page.iconColor
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = page.titleText
        titleLabel.font = MahjongTypography.dynastyFont(size: 18, weight: .semibold)
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let descriptionLabel = UILabel()
        descriptionLabel.text = page.descriptionText
        descriptionLabel.font = MahjongTypography.bodyFont()
        descriptionLabel.textColor = JadeColorPalette.scrollTextGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        cardView.addSubview(stepNumberView)
        stepNumberView.addSubview(stepNumberLabel)
        cardView.addSubview(iconContainer)
        iconContainer.addSubview(iconImageView)
        cardView.addSubview(titleLabel)
        cardView.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            cardView.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),

            stepNumberView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            stepNumberView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            stepNumberView.widthAnchor.constraint(equalToConstant: 32),
            stepNumberView.heightAnchor.constraint(equalToConstant: 32),

            stepNumberLabel.centerXAnchor.constraint(equalTo: stepNumberView.centerXAnchor),
            stepNumberLabel.centerYAnchor.constraint(equalTo: stepNumberView.centerYAnchor),

            iconContainer.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            iconContainer.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            iconContainer.widthAnchor.constraint(equalToConstant: 50),
            iconContainer.heightAnchor.constraint(equalToConstant: 50),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 28),
            iconImageView.heightAnchor.constraint(equalToConstant: 28),

            titleLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: stepNumberView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: iconContainer.leadingAnchor, constant: -12),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            descriptionLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])

        return cardView
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        generateSelectionVibration()
        navigationController?.popViewController(animated: true)
    }
}
