//
//  PorcelainGameplayViewController.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Gameplay View Controller
final class PorcelainGameplayViewController: UIViewController, CeladonHapticFeedbackProvider, PorcelainGameStateObserver {

    // MARK: - Properties
    private let headerVessel: UIView = UIView()
    private let backButton: JadeIconButton = JadeIconButton()
    private let levelTitleLabel: UILabel = UILabel()
    private let levelBadge: UIView = UIView()
    private let levelNumberLabel: UILabel = UILabel()
    private let resetButton: JadeIconButton = JadeIconButton()

    private let gameAreaVessel: UIView = UIView()
    private let connectionLineView: JadeConnectionLineView = JadeConnectionLineView()
    private var tileViewManifest: [CeladonTileView] = []

    private let controlPanelVessel: UIView = UIView()
    private let instructionLabel: UILabel = UILabel()
    private let undoButton: LotusOutlineButton = LotusOutlineButton()
    private let validateButton: CeladonGradientButton = CeladonGradientButton()

    private let echelonNumber: Int
    private var stageConfiguration: BambooStageConfiguration?
    private var tileEntities: [BambooTileEntity] = []
    private var connectionSequence: [Int] = []
    private var gameState: JadeGameState = .dormant

    // MARK: - Initialization
    init(echelonNumber: Int) {
        self.echelonNumber = echelonNumber
        super.init(nibName: nil, bundle: nil)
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
        loadStageConfiguration()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if gameState == .dormant {
            positionTilesInGameArea()
            gameState = .inProgress
        }
    }

    // MARK: - Setup
    private func establishFoundation() {
        view.backgroundColor = JadeColorPalette.parchmentCream

        // Header
        headerVessel.backgroundColor = JadeColorPalette.moonlightWhite
        headerVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        headerVessel.layer.shadowOffset = CGSize(width: 0, height: 2)
        headerVessel.layer.shadowRadius = 8
        headerVessel.layer.shadowOpacity = 0.08
        headerVessel.translatesAutoresizingMaskIntoConstraints = false

        backButton.configureIcon(systemName: "chevron.left")
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false

        levelTitleLabel.text = "Level"
        levelTitleLabel.font = MahjongTypography.dynastyFont(size: 16, weight: .medium)
        levelTitleLabel.textColor = JadeColorPalette.scrollTextGray
        levelTitleLabel.translatesAutoresizingMaskIntoConstraints = false

        levelBadge.backgroundColor = JadeColorPalette.emperorJade
        levelBadge.layer.cornerRadius = 16
        levelBadge.translatesAutoresizingMaskIntoConstraints = false

        levelNumberLabel.text = "\(echelonNumber)"
        levelNumberLabel.font = MahjongTypography.dynastyFont(size: 18, weight: .bold)
        levelNumberLabel.textColor = JadeColorPalette.moonlightWhite
        levelNumberLabel.textAlignment = .center
        levelNumberLabel.translatesAutoresizingMaskIntoConstraints = false

        resetButton.configureIcon(systemName: "arrow.counterclockwise")
        resetButton.addTarget(self, action: #selector(resetButtonTapped), for: .touchUpInside)
        resetButton.translatesAutoresizingMaskIntoConstraints = false

        // Game Area
        gameAreaVessel.backgroundColor = JadeColorPalette.moonlightWhite
        gameAreaVessel.layer.cornerRadius = 24
        gameAreaVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        gameAreaVessel.layer.shadowOffset = CGSize(width: 0, height: 4)
        gameAreaVessel.layer.shadowRadius = 16
        gameAreaVessel.layer.shadowOpacity = 0.1
        gameAreaVessel.translatesAutoresizingMaskIntoConstraints = false

        connectionLineView.translatesAutoresizingMaskIntoConstraints = false

        // Control Panel
        controlPanelVessel.backgroundColor = JadeColorPalette.moonlightWhite
        controlPanelVessel.layer.cornerRadius = 20
        controlPanelVessel.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        controlPanelVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        controlPanelVessel.layer.shadowOffset = CGSize(width: 0, height: -4)
        controlPanelVessel.layer.shadowRadius = 16
        controlPanelVessel.layer.shadowOpacity = 0.1
        controlPanelVessel.translatesAutoresizingMaskIntoConstraints = false

        instructionLabel.text = "Connect tiles from 1 to \(min(echelonNumber + 2, 9))"
        instructionLabel.font = MahjongTypography.bodyFont()
        instructionLabel.textColor = JadeColorPalette.scrollTextGray
        instructionLabel.textAlignment = .center
        instructionLabel.translatesAutoresizingMaskIntoConstraints = false

        undoButton.setTitle("Undo", for: .normal)
        undoButton.addTarget(self, action: #selector(undoButtonTapped), for: .touchUpInside)
        undoButton.isEnabled = false
        undoButton.alpha = 0.5
        undoButton.translatesAutoresizingMaskIntoConstraints = false

        validateButton.setTitle("Check Solution", for: .normal)
        validateButton.addTarget(self, action: #selector(validateButtonTapped), for: .touchUpInside)
        validateButton.isEnabled = false
        validateButton.alpha = 0.5
        validateButton.translatesAutoresizingMaskIntoConstraints = false
    }

    private func arrangeComponents() {
        view.addSubview(headerVessel)
        headerVessel.addSubview(backButton)
        headerVessel.addSubview(levelTitleLabel)
        headerVessel.addSubview(levelBadge)
        levelBadge.addSubview(levelNumberLabel)
        headerVessel.addSubview(resetButton)

        view.addSubview(gameAreaVessel)
        gameAreaVessel.addSubview(connectionLineView)

        view.addSubview(controlPanelVessel)
        controlPanelVessel.addSubview(instructionLabel)
        controlPanelVessel.addSubview(undoButton)
        controlPanelVessel.addSubview(validateButton)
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

            levelTitleLabel.centerYAnchor.constraint(equalTo: backButton.centerYAnchor, constant: -12),
            levelTitleLabel.centerXAnchor.constraint(equalTo: headerVessel.centerXAnchor),

            levelBadge.topAnchor.constraint(equalTo: levelTitleLabel.bottomAnchor, constant: 4),
            levelBadge.centerXAnchor.constraint(equalTo: headerVessel.centerXAnchor),
            levelBadge.widthAnchor.constraint(equalToConstant: 48),
            levelBadge.heightAnchor.constraint(equalToConstant: 32),

            levelNumberLabel.centerXAnchor.constraint(equalTo: levelBadge.centerXAnchor),
            levelNumberLabel.centerYAnchor.constraint(equalTo: levelBadge.centerYAnchor),

            resetButton.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            resetButton.trailingAnchor.constraint(equalTo: headerVessel.trailingAnchor, constant: -16),
            resetButton.widthAnchor.constraint(equalToConstant: 44),
            resetButton.heightAnchor.constraint(equalToConstant: 44),

            controlPanelVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            controlPanelVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            controlPanelVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            instructionLabel.topAnchor.constraint(equalTo: controlPanelVessel.topAnchor, constant: 20),
            instructionLabel.leadingAnchor.constraint(equalTo: controlPanelVessel.leadingAnchor, constant: 20),
            instructionLabel.trailingAnchor.constraint(equalTo: controlPanelVessel.trailingAnchor, constant: -20),

            undoButton.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 16),
            undoButton.leadingAnchor.constraint(equalTo: controlPanelVessel.leadingAnchor, constant: 20),
            undoButton.heightAnchor.constraint(equalToConstant: 50),

            validateButton.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 16),
            validateButton.leadingAnchor.constraint(equalTo: undoButton.trailingAnchor, constant: 12),
            validateButton.trailingAnchor.constraint(equalTo: controlPanelVessel.trailingAnchor, constant: -20),
            validateButton.heightAnchor.constraint(equalToConstant: 50),
            validateButton.widthAnchor.constraint(equalTo: undoButton.widthAnchor, multiplier: 2),
            validateButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -16),

            gameAreaVessel.topAnchor.constraint(equalTo: headerVessel.bottomAnchor, constant: 16),
            gameAreaVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            gameAreaVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            gameAreaVessel.bottomAnchor.constraint(equalTo: controlPanelVessel.topAnchor, constant: -16),

            connectionLineView.topAnchor.constraint(equalTo: gameAreaVessel.topAnchor),
            connectionLineView.leadingAnchor.constraint(equalTo: gameAreaVessel.leadingAnchor),
            connectionLineView.trailingAnchor.constraint(equalTo: gameAreaVessel.trailingAnchor),
            connectionLineView.bottomAnchor.constraint(equalTo: gameAreaVessel.bottomAnchor)
        ])
    }

    // MARK: - Game Logic
    private func loadStageConfiguration() {
        guard let config = StageBlueprintArchitect.sharedArchitect.retrieveBlueprint(for: echelonNumber) else {
            return
        }

        stageConfiguration = config
        tileEntities.removeAll()

        // Create tile entities
        for i in 0..<config.tileQuantity {
            let tile = BambooTileEntity(
                numericalValue: i + 1,
                porcelainPosition: config.tileArrangements[i],
                vesselIdentifier: UUID().uuidString
            )
            tileEntities.append(tile)
        }

        instructionLabel.text = "Connect tiles from 1 to \(config.tileQuantity)"
    }

    private func positionTilesInGameArea() {
        // Remove existing tile views
        tileViewManifest.forEach { $0.removeFromSuperview() }
        tileViewManifest.removeAll()

        let gameAreaBounds = gameAreaVessel.bounds
        let tileSize: CGFloat = min(60, gameAreaBounds.width / 7)
        let padding: CGFloat = tileSize / 2 + 10

        for (index, entity) in tileEntities.enumerated() {
            let tileView = CeladonTileView()
            tileView.tileEntity = entity

            // Calculate position within game area
            let x = padding + (gameAreaBounds.width - 2 * padding) * entity.porcelainPosition.x
            let y = padding + (gameAreaBounds.height - 2 * padding) * entity.porcelainPosition.y

            tileView.frame = CGRect(
                x: x - tileSize / 2,
                y: y - tileSize * 0.7,
                width: tileSize,
                height: tileSize * 1.4
            )

            tileView.tapHandler = { [weak self] tappedTile in
                self?.handleTileTap(tappedTile, at: index)
            }

            // Animate tile appearance
            tileView.alpha = 0
            tileView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)

            gameAreaVessel.addSubview(tileView)
            tileViewManifest.append(tileView)

            UIView.animate(withDuration: 0.4, delay: Double(index) * 0.08, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5) {
                tileView.alpha = 1
                tileView.transform = .identity
            }
        }
    }

    private func handleTileTap(_ tileView: CeladonTileView, at index: Int) {
        guard gameState == .inProgress else { return }
        guard let entity = tileView.tileEntity else { return }

        generateSelectionVibration()

        // First tile must be 1
        if connectionSequence.isEmpty {
            if entity.numericalValue == 1 {
                connectionSequence.append(index)
                tileView.isSelectedTile = true
                tileView.isConnected = true
                updateButtonStates()
            } else {
                tileView.executeErrorShake()
                showHintMessage("Start with tile 1")
            }
            return
        }

        // Check if this is the next tile in sequence
        let lastIndex = connectionSequence.last!
        let lastValue = tileEntities[lastIndex].numericalValue
        let expectedValue = lastValue + 1

        if entity.numericalValue == expectedValue {
            // Create connection line
            let lastTileView = tileViewManifest[lastIndex]
            let connection = CeladonConnectionLine(
                originTileIndex: lastIndex,
                terminusTileIndex: index,
                originCoordinate: lastTileView.center,
                terminusCoordinate: tileView.center
            )
            connectionLineView.appendConnection(connection)

            // Update tile states
            lastTileView.isSelectedTile = false
            tileView.isSelectedTile = true
            tileView.isConnected = true

            connectionSequence.append(index)
            updateButtonStates()

            // Check if all tiles are connected
            if connectionSequence.count == tileEntities.count {
                instructionLabel.text = "All connected! Verify your solution."
                generateSuccessVibration()
            }
        } else {
            tileView.executeErrorShake()
            showHintMessage("Connect to tile \(expectedValue) next")
        }
    }

    private func showHintMessage(_ message: String) {
        let originalText = instructionLabel.text
        instructionLabel.text = message
        instructionLabel.textColor = JadeColorPalette.cinnabarRed

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.instructionLabel.text = originalText
            self.instructionLabel.textColor = JadeColorPalette.scrollTextGray
        }
    }

    private func updateButtonStates() {
        let hasConnections = !connectionSequence.isEmpty
        let allConnected = connectionSequence.count == tileEntities.count

        undoButton.isEnabled = hasConnections
        undoButton.alpha = hasConnections ? 1.0 : 0.5

        validateButton.isEnabled = allConnected
        validateButton.alpha = allConnected ? 1.0 : 0.5
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        generateSelectionVibration()

        if connectionSequence.isEmpty {
            navigationController?.popViewController(animated: true)
        } else {
            showExitConfirmation()
        }
    }

    @objc private func resetButtonTapped() {
        generateSelectionVibration()
        resetGameState()
    }

    @objc private func undoButtonTapped() {
        guard !connectionSequence.isEmpty else { return }

        generateSelectionVibration()

        // Remove last connection
        let lastIndex = connectionSequence.removeLast()
        let lastTileView = tileViewManifest[lastIndex]
        lastTileView.isSelectedTile = false
        lastTileView.isConnected = false

        // Update previous tile's selection state
        if let newLastIndex = connectionSequence.last {
            tileViewManifest[newLastIndex].isSelectedTile = true
        }

        // Redraw connections
        connectionLineView.clearAllConnections(animated: false)
        for i in 0..<(connectionSequence.count) {
            if i < connectionSequence.count - 1 {
                continue
            }
            // Rebuild all remaining connections
        }
        rebuildConnections()

        updateButtonStates()
        instructionLabel.text = "Connect tiles from 1 to \(tileEntities.count)"
    }

    private func rebuildConnections() {
        connectionLineView.clearAllConnections(animated: false)

        for i in 0..<(connectionSequence.count - 1) {
            let originIndex = connectionSequence[i]
            let terminusIndex = connectionSequence[i + 1]
            let originTile = tileViewManifest[originIndex]
            let terminusTile = tileViewManifest[terminusIndex]

            let connection = CeladonConnectionLine(
                originTileIndex: originIndex,
                terminusTileIndex: terminusIndex,
                originCoordinate: originTile.center,
                terminusCoordinate: terminusTile.center
            )
            connectionLineView.appendConnection(connection, animated: false)
        }
    }

    @objc private func validateButtonTapped() {
        generateSelectionVibration()

        let connections = connectionLineView.retrieveAllConnections()
        let isValid = TerracottaIntersectionValidator.validateNoIntersections(lines: connections)

        if isValid {
            handleVictory()
        } else {
            handleDefeat()
        }
    }

    private func handleVictory() {
        gameState = .triumphant
        generateSuccessVibration()

        // Save progress
        PersistenceOracle.sharedVault.markStageAsConquered(echelonNumber)

        // Animate success
        connectionLineView.updateLineColor(JadeColorPalette.validConnectionLine)
        tileViewManifest.forEach { $0.executeSuccessAnimation() }

        // Show victory dialog
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            self.showVictoryDialog()
        }
    }

    private func handleDefeat() {
        gameState = .vanquished
        generateErrorVibration()

        // Animate failure
        connectionLineView.updateLineColor(JadeColorPalette.invalidConnectionLine)
        tileViewManifest.forEach { $0.executeErrorShake() }

        // Show failure dialog
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.showDefeatDialog()
        }
    }

    private func showVictoryDialog() {
        let dialog = TriumphDialogController(levelNumber: echelonNumber)

        if echelonNumber < 50 {
            dialog.appendAction(OrchidDialogAction(titleText: "Next Level", stylization: .primary) { [weak self] in
                self?.proceedToNextLevel()
            })
        }

        dialog.appendAction(OrchidDialogAction(titleText: "Level Select", stylization: .secondary) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })

        present(dialog, animated: true)
    }

    private func showDefeatDialog() {
        let dialog = VanquishedDialogController()

        dialog.appendAction(OrchidDialogAction(titleText: "Try Again", stylization: .primary) { [weak self] in
            self?.resetGameState()
        })

        dialog.appendAction(OrchidDialogAction(titleText: "Give Up", stylization: .secondary) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })

        present(dialog, animated: true)
    }

    private func showExitConfirmation() {
        let dialog = PorcelainDialogController(
            title: "Leave Game?",
            message: "Your current progress will be lost.",
            iconSystemName: "exclamationmark.triangle.fill"
        )
        dialog.configureIconTint(JadeColorPalette.dynastyAmber)

        dialog.appendAction(OrchidDialogAction(titleText: "Leave", stylization: .destructive) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })

        dialog.appendAction(OrchidDialogAction(titleText: "Stay", stylization: .secondary, handler: nil))

        present(dialog, animated: true)
    }

    private func resetGameState() {
        gameState = .inProgress

        // Reset tiles
        connectionSequence.removeAll()
        tileViewManifest.forEach { $0.resetTileState() }
        connectionLineView.clearAllConnections()
        connectionLineView.updateLineColor(JadeColorPalette.connectionLine, animated: false)

        updateButtonStates()
        instructionLabel.text = "Connect tiles from 1 to \(tileEntities.count)"
        instructionLabel.textColor = JadeColorPalette.scrollTextGray
    }

    private func proceedToNextLevel() {
        let nextLevel = echelonNumber + 1
        let nextVC = PorcelainGameplayViewController(echelonNumber: nextLevel)

        // Replace current view controller
        var viewControllers = navigationController?.viewControllers ?? []
        viewControllers.removeLast()
        viewControllers.append(nextVC)
        navigationController?.setViewControllers(viewControllers, animated: true)
    }

    // MARK: - PorcelainGameStateObserver
    func gameStateTransmuted(to newState: JadeGameState) {
        gameState = newState
    }

    func connectionEstablished(from origin: Int, to terminus: Int) {
        // Handle connection established
    }

    func validationCompleted(isVictorious: Bool) {
        if isVictorious {
            handleVictory()
        } else {
            handleDefeat()
        }
    }
}
