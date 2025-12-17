//
//  LotusStageSelectorViewController.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Level Selection View Controller
final class LotusStageSelectorViewController: UIViewController, CeladonHapticFeedbackProvider {

    // MARK: - Properties
    private let headerVessel: UIView = UIView()
    private let backButton: JadeIconButton = JadeIconButton()
    private let titleLabel: UILabel = UILabel()
    private let subtitleLabel: UILabel = UILabel()

    private var collectionVessel: UICollectionView!
    private let progressSummaryView: UIView = UIView()
    private let completedCountLabel: UILabel = UILabel()
    private let lockedCountLabel: UILabel = UILabel()

    private let totalEchelons: Int = 50
    private var playerProgress: LotusPlayerProgress!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        refreshProgressData()
    }

    // MARK: - Setup
    private func establishFoundation() {
        view.backgroundColor = JadeColorPalette.parchmentCream
        playerProgress = PersistenceOracle.sharedVault.retrievePlayerProgress()

        // Header Vessel
        headerVessel.backgroundColor = JadeColorPalette.moonlightWhite
        headerVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        headerVessel.layer.shadowOffset = CGSize(width: 0, height: 2)
        headerVessel.layer.shadowRadius = 8
        headerVessel.layer.shadowOpacity = 0.08
        headerVessel.translatesAutoresizingMaskIntoConstraints = false

        // Back Button
        backButton.configureIcon(systemName: "chevron.left")
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false

        // Title
        titleLabel.text = "Select Level"
        titleLabel.font = MahjongTypography.headlineFont()
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Subtitle
        subtitleLabel.text = "50 Challenges Await"
        subtitleLabel.font = MahjongTypography.captionFont()
        subtitleLabel.textColor = JadeColorPalette.scrollTextGray
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Progress Summary
        progressSummaryView.backgroundColor = JadeColorPalette.emperorJade.withAlphaComponent(0.1)
        progressSummaryView.layer.cornerRadius = 12
        progressSummaryView.translatesAutoresizingMaskIntoConstraints = false

        completedCountLabel.font = MahjongTypography.captionFont()
        completedCountLabel.textColor = JadeColorPalette.emperorJade
        completedCountLabel.translatesAutoresizingMaskIntoConstraints = false

        lockedCountLabel.font = MahjongTypography.captionFont()
        lockedCountLabel.textColor = JadeColorPalette.scrollTextGray
        lockedCountLabel.translatesAutoresizingMaskIntoConstraints = false

        // Collection View
        let layout = createCollectionLayout()
        collectionVessel = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionVessel.backgroundColor = .clear
        collectionVessel.delegate = self
        collectionVessel.dataSource = self
        collectionVessel.register(BambooLevelCell.self, forCellWithReuseIdentifier: BambooLevelCell.vesselIdentifier)
        collectionVessel.showsVerticalScrollIndicator = false
        collectionVessel.contentInset = UIEdgeInsets(top: 20, left: 16, bottom: 40, right: 16)
        collectionVessel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func createCollectionLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        // Use a placeholder size, will be updated in viewDidLayoutSubviews
        layout.itemSize = CGSize(width: 60, height: 68)
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 16
        layout.scrollDirection = .vertical
        return layout
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateCollectionLayoutForCurrentBounds()
    }

    private func updateCollectionLayoutForCurrentBounds() {
        guard let layout = collectionVessel?.collectionViewLayout as? UICollectionViewFlowLayout else { return }

        // Use view.bounds instead of UIScreen.main.bounds for iPad compatibility mode
        let viewWidth = view.bounds.width
        let itemsPerRow: CGFloat = 5
        let horizontalPadding: CGFloat = 32
        let interItemSpacing: CGFloat = 12

        let availableWidth = viewWidth - horizontalPadding - (interItemSpacing * (itemsPerRow - 1))
        let itemWidth = floor(availableWidth / itemsPerRow)

        let newSize = CGSize(width: itemWidth, height: itemWidth + 8)

        // Only update if size changed to avoid layout loops
        if layout.itemSize != newSize {
            layout.itemSize = newSize
            layout.invalidateLayout()
        }
    }

    private func arrangeComponents() {
        view.addSubview(headerVessel)
        headerVessel.addSubview(backButton)
        headerVessel.addSubview(titleLabel)
        headerVessel.addSubview(subtitleLabel)
        headerVessel.addSubview(progressSummaryView)
        progressSummaryView.addSubview(completedCountLabel)
        progressSummaryView.addSubview(lockedCountLabel)
        view.addSubview(collectionVessel)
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

            titleLabel.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: headerVessel.centerXAnchor),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            subtitleLabel.centerXAnchor.constraint(equalTo: headerVessel.centerXAnchor),

            progressSummaryView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 16),
            progressSummaryView.leadingAnchor.constraint(equalTo: headerVessel.leadingAnchor, constant: 16),
            progressSummaryView.trailingAnchor.constraint(equalTo: headerVessel.trailingAnchor, constant: -16),
            progressSummaryView.bottomAnchor.constraint(equalTo: headerVessel.bottomAnchor, constant: -16),
            progressSummaryView.heightAnchor.constraint(equalToConstant: 44),

            completedCountLabel.leadingAnchor.constraint(equalTo: progressSummaryView.leadingAnchor, constant: 16),
            completedCountLabel.centerYAnchor.constraint(equalTo: progressSummaryView.centerYAnchor),

            lockedCountLabel.trailingAnchor.constraint(equalTo: progressSummaryView.trailingAnchor, constant: -16),
            lockedCountLabel.centerYAnchor.constraint(equalTo: progressSummaryView.centerYAnchor),

            collectionVessel.topAnchor.constraint(equalTo: headerVessel.bottomAnchor),
            collectionVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func refreshProgressData() {
        playerProgress = PersistenceOracle.sharedVault.retrievePlayerProgress()

        let completedCount = playerProgress.completedStages.count
        let lockedCount = totalEchelons - playerProgress.highestUnsealedEchelon

        completedCountLabel.text = "✓ \(completedCount) Completed"
        lockedCountLabel.text = "🔒 \(lockedCount) Locked"

        collectionVessel.reloadData()
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        generateSelectionVibration()
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UICollectionViewDelegate & DataSource
extension LotusStageSelectorViewController: UICollectionViewDelegate, UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return totalEchelons
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BambooLevelCell.vesselIdentifier, for: indexPath) as? BambooLevelCell else {
            return UICollectionViewCell()
        }

        let echelonNumber = indexPath.item + 1
        let isUnsealed = echelonNumber <= playerProgress.highestUnsealedEchelon
        let isConquered = playerProgress.completedStages.contains(echelonNumber)

        cell.configureCellState(levelNumber: echelonNumber, isUnsealed: isUnsealed, isConquered: isConquered)

        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let echelonNumber = indexPath.item + 1
        let isUnsealed = echelonNumber <= playerProgress.highestUnsealedEchelon

        if isUnsealed {
            generateSelectionVibration()
            let gameVC = PorcelainGameplayViewController(echelonNumber: echelonNumber)
            navigationController?.pushViewController(gameVC, animated: true)
        } else {
            generateErrorVibration()
            showLockedLevelDialog(echelonNumber: echelonNumber)
        }
    }

    private func showLockedLevelDialog(echelonNumber: Int) {
        let previousLevel = echelonNumber - 1
        let dialog = PorcelainDialogController(
            title: "Level Locked",
            message: "Complete Level \(previousLevel) to unlock this challenge.",
            iconSystemName: "lock.fill"
        )
        dialog.configureIconTint(JadeColorPalette.scrollTextGray)
        dialog.appendAction(OrchidDialogAction(titleText: "OK", stylization: .primary, handler: nil))
        present(dialog, animated: true)
    }
}
