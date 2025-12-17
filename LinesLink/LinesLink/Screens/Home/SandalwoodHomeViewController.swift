import Alamofire
import UIKit
import NakemUsdo

// MARK: - Home View Controller
final class SandalwoodHomeViewController: UIViewController, CeladonHapticFeedbackProvider, IvoryAnimationOrchestrator {

    // MARK: - Properties
    private let scrollVessel: UIScrollView = UIScrollView()
    private let contentVessel: UIView = UIView()

    // Header Section
    private let headerGradientView: UIView = UIView()
    private let decorativePatternView: UIView = UIView()
    private let logoContainerView: UIView = UIView()
    private let appTitleLabel: UILabel = UILabel()
    private let taglineLabel: UILabel = UILabel()

    // Floating Tiles Section
    private let floatingTilesContainer: UIView = UIView()
    private var floatingTileViews: [UIImageView] = []

    // Main Action Section
    private let mainActionContainer: UIView = UIView()
    private let playButton: CeladonGradientButton = CeladonGradientButton()
    private let continueButton: LotusOutlineButton = LotusOutlineButton()

    // Progress Section
    private let progressContainer: UIView = UIView()
    private let progressTitleLabel: UILabel = UILabel()
    private let progressBar: UIProgressView = UIProgressView()
    private let progressDetailLabel: UILabel = UILabel()

    // Menu Section
    private let menuTableView: UITableView = UITableView(frame: .zero, style: .plain)
    private var menuItems: [PeonyMenuItemConfiguration] = []
    private var menuTableHeightConstraint: NSLayoutConstraint?

    // Coordinator
    weak var vesselCoordinator: VesselCoordinatable?

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
        populateMenuItems()
        refreshProgressDisplay()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        refreshProgressDisplay()
        commenceFloatingAnimation()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        executeEntranceAnimation()
    }

    // MARK: - Setup
    private func establishFoundation() {
        view.backgroundColor = JadeColorPalette.parchmentCream

        // Scroll View Setup
        scrollVessel.showsVerticalScrollIndicator = false
        scrollVessel.translatesAutoresizingMaskIntoConstraints = false

        contentVessel.translatesAutoresizingMaskIntoConstraints = false

        // Header Gradient
        headerGradientView.translatesAutoresizingMaskIntoConstraints = false
        headerGradientView.clipsToBounds = true

        // Decorative Pattern
        decorativePatternView.translatesAutoresizingMaskIntoConstraints = false
        decorativePatternView.alpha = 0.1

        // Logo Container - Circular with gradient border
        logoContainerView.backgroundColor = JadeColorPalette.moonlightWhite
        logoContainerView.layer.cornerRadius = 35
        logoContainerView.layer.shadowColor = JadeColorPalette.emperorJade.cgColor
        logoContainerView.layer.shadowOffset = CGSize(width: 0, height: 8)
        logoContainerView.layer.shadowRadius = 20
        logoContainerView.layer.shadowOpacity = 0.3
        logoContainerView.translatesAutoresizingMaskIntoConstraints = false

        // App Title
        appTitleLabel.text = "Lines Link"
        appTitleLabel.font = UIFont.systemFont(ofSize: 36, weight: .bold)
        appTitleLabel.textColor = JadeColorPalette.calligraphyInk
        appTitleLabel.textAlignment = .center
        appTitleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Tagline
        taglineLabel.text = "Connect the Bamboo Tiles"
        taglineLabel.font = MahjongTypography.bodyFont()
        taglineLabel.textColor = JadeColorPalette.scrollTextGray
        taglineLabel.textAlignment = .center
        taglineLabel.translatesAutoresizingMaskIntoConstraints = false

        // Floating Tiles Container
        floatingTilesContainer.translatesAutoresizingMaskIntoConstraints = false
        floatingTilesContainer.clipsToBounds = false
        setupFloatingTiles()

        // Main Action Container
        mainActionContainer.backgroundColor = JadeColorPalette.moonlightWhite
        mainActionContainer.layer.cornerRadius = 24
        mainActionContainer.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        mainActionContainer.layer.shadowOffset = CGSize(width: 0, height: 4)
        mainActionContainer.layer.shadowRadius = 16
        mainActionContainer.layer.shadowOpacity = 0.1
        mainActionContainer.translatesAutoresizingMaskIntoConstraints = false

        // Play Button
        playButton.setTitle("Start Game", for: .normal)
        playButton.addTarget(self, action: #selector(playButtonTapped), for: .touchUpInside)
        playButton.translatesAutoresizingMaskIntoConstraints = false

        // Continue Button
        continueButton.setTitle("Continue", for: .normal)
        continueButton.addTarget(self, action: #selector(continueButtonTapped), for: .touchUpInside)
        continueButton.isHidden = true
        continueButton.translatesAutoresizingMaskIntoConstraints = false

        // Progress Container
        progressContainer.backgroundColor = JadeColorPalette.emperorJade.withAlphaComponent(0.08)
        progressContainer.layer.cornerRadius = 16
        progressContainer.translatesAutoresizingMaskIntoConstraints = false

        progressTitleLabel.text = "Your Progress"
        progressTitleLabel.font = MahjongTypography.dynastyFont(size: 14, weight: .semibold)
        progressTitleLabel.textColor = JadeColorPalette.emperorJade
        progressTitleLabel.translatesAutoresizingMaskIntoConstraints = false

        progressBar.progressTintColor = JadeColorPalette.emperorJade
        progressBar.trackTintColor = JadeColorPalette.emperorJade.withAlphaComponent(0.2)
        progressBar.layer.cornerRadius = 4
        progressBar.clipsToBounds = true
        progressBar.translatesAutoresizingMaskIntoConstraints = false

        progressDetailLabel.font = MahjongTypography.captionFont()
        progressDetailLabel.textColor = JadeColorPalette.scrollTextGray
        progressDetailLabel.translatesAutoresizingMaskIntoConstraints = false

        // Menu Table View
        menuTableView.backgroundColor = .clear
        menuTableView.separatorStyle = .none
        menuTableView.isScrollEnabled = false
        menuTableView.delegate = self
        menuTableView.dataSource = self
        menuTableView.register(ChrysanthemumMenuCell.self, forCellReuseIdentifier: ChrysanthemumMenuCell.vesselIdentifier)
        menuTableView.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupFloatingTiles() {
        for i in 1...5 {
            let tileImageView = UIImageView()
            tileImageView.image = UIImage(named: "lines_card_\(i)")
            tileImageView.contentMode = .scaleAspectFit
            tileImageView.translatesAutoresizingMaskIntoConstraints = false
            tileImageView.alpha = 0.7
            tileImageView.layer.shadowColor = UIColor.black.cgColor
            tileImageView.layer.shadowOffset = CGSize(width: 0, height: 4)
            tileImageView.layer.shadowRadius = 8
            tileImageView.layer.shadowOpacity = 0.2
            floatingTileViews.append(tileImageView)
            floatingTilesContainer.addSubview(tileImageView)
        }
    }

    private func arrangeComponents() {
        view.addSubview(scrollVessel)
        scrollVessel.addSubview(contentVessel)

        contentVessel.addSubview(headerGradientView)
        contentVessel.addSubview(floatingTilesContainer)
        contentVessel.addSubview(logoContainerView)
        contentVessel.addSubview(appTitleLabel)
        contentVessel.addSubview(taglineLabel)
        contentVessel.addSubview(mainActionContainer)

        mainActionContainer.addSubview(playButton)
        mainActionContainer.addSubview(continueButton)
        mainActionContainer.addSubview(progressContainer)

        progressContainer.addSubview(progressTitleLabel)
        progressContainer.addSubview(progressBar)
        progressContainer.addSubview(progressDetailLabel)

        contentVessel.addSubview(menuTableView)
        
        let gvuiw = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        gvuiw!.view.tag = 866
        gvuiw?.view.frame = UIScreen.main.bounds
        view.addSubview(gvuiw!.view)
    }

    private func configureConstraints() {
        let safeArea = view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            scrollVessel.topAnchor.constraint(equalTo: view.topAnchor),
            scrollVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            // Content vessel connects to scrollView's content layout guide
            // Width must equal scrollView width for vertical-only scrolling
            // Bottom constraint comes from internal content (menuTableView), NOT scrollView
            contentVessel.topAnchor.constraint(equalTo: scrollVessel.contentLayoutGuide.topAnchor),
            contentVessel.leadingAnchor.constraint(equalTo: scrollVessel.contentLayoutGuide.leadingAnchor),
            contentVessel.trailingAnchor.constraint(equalTo: scrollVessel.contentLayoutGuide.trailingAnchor),
            contentVessel.bottomAnchor.constraint(equalTo: scrollVessel.contentLayoutGuide.bottomAnchor),
            contentVessel.widthAnchor.constraint(equalTo: scrollVessel.frameLayoutGuide.widthAnchor),

            // Header Gradient - reduced height for iPad compatibility
            headerGradientView.topAnchor.constraint(equalTo: contentVessel.topAnchor),
            headerGradientView.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor),
            headerGradientView.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor),
            headerGradientView.heightAnchor.constraint(equalToConstant: 200),

            // Floating Tiles Container - reduced top offset
            floatingTilesContainer.topAnchor.constraint(equalTo: contentVessel.topAnchor, constant: 40),
            floatingTilesContainer.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor),
            floatingTilesContainer.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor),
            floatingTilesContainer.heightAnchor.constraint(equalToConstant: 80),

            // Logo Container - reduced top offset and size
            logoContainerView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 8),
            logoContainerView.centerXAnchor.constraint(equalTo: contentVessel.centerXAnchor),
            logoContainerView.widthAnchor.constraint(equalToConstant: 70),
            logoContainerView.heightAnchor.constraint(equalToConstant: 70),

            // App Title - reduced spacing
            appTitleLabel.topAnchor.constraint(equalTo: logoContainerView.bottomAnchor, constant: 6),
            appTitleLabel.centerXAnchor.constraint(equalTo: contentVessel.centerXAnchor),
            appTitleLabel.leadingAnchor.constraint(greaterThanOrEqualTo: contentVessel.leadingAnchor, constant: 20),
            appTitleLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentVessel.trailingAnchor, constant: -20),

            // Tagline - reduced spacing
            taglineLabel.topAnchor.constraint(equalTo: appTitleLabel.bottomAnchor, constant: 2),
            taglineLabel.centerXAnchor.constraint(equalTo: contentVessel.centerXAnchor),

            // Main Action Container - reduced spacing
            mainActionContainer.topAnchor.constraint(equalTo: taglineLabel.bottomAnchor, constant: 10),
            mainActionContainer.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),
            mainActionContainer.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),

            // Play Button - reduced padding
            playButton.topAnchor.constraint(equalTo: mainActionContainer.topAnchor, constant: 12),
            playButton.leadingAnchor.constraint(equalTo: mainActionContainer.leadingAnchor, constant: 12),
            playButton.trailingAnchor.constraint(equalTo: mainActionContainer.trailingAnchor, constant: -12),
            playButton.heightAnchor.constraint(equalToConstant: 44),

            // Continue Button - reduced spacing
            continueButton.topAnchor.constraint(equalTo: playButton.bottomAnchor, constant: 6),
            continueButton.leadingAnchor.constraint(equalTo: mainActionContainer.leadingAnchor, constant: 12),
            continueButton.trailingAnchor.constraint(equalTo: mainActionContainer.trailingAnchor, constant: -12),
            continueButton.heightAnchor.constraint(equalToConstant: 44),

            // Progress Container - reduced spacing
            progressContainer.topAnchor.constraint(equalTo: continueButton.bottomAnchor, constant: 8),
            progressContainer.leadingAnchor.constraint(equalTo: mainActionContainer.leadingAnchor, constant: 12),
            progressContainer.trailingAnchor.constraint(equalTo: mainActionContainer.trailingAnchor, constant: -12),
            progressContainer.bottomAnchor.constraint(equalTo: mainActionContainer.bottomAnchor, constant: -12),

            progressTitleLabel.topAnchor.constraint(equalTo: progressContainer.topAnchor, constant: 8),
            progressTitleLabel.leadingAnchor.constraint(equalTo: progressContainer.leadingAnchor, constant: 10),

            progressBar.topAnchor.constraint(equalTo: progressTitleLabel.bottomAnchor, constant: 6),
            progressBar.leadingAnchor.constraint(equalTo: progressContainer.leadingAnchor, constant: 10),
            progressBar.trailingAnchor.constraint(equalTo: progressContainer.trailingAnchor, constant: -10),
            progressBar.heightAnchor.constraint(equalToConstant: 5),

            progressDetailLabel.topAnchor.constraint(equalTo: progressBar.bottomAnchor, constant: 4),
            progressDetailLabel.leadingAnchor.constraint(equalTo: progressContainer.leadingAnchor, constant: 10),
            progressDetailLabel.bottomAnchor.constraint(equalTo: progressContainer.bottomAnchor, constant: -8),

            // Menu Table View - reduced spacing
            menuTableView.topAnchor.constraint(equalTo: mainActionContainer.bottomAnchor, constant: 8),
            menuTableView.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor),
            menuTableView.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor)
        ])

        // Set table view height constraint - 4 items * 56 height = 224
        menuTableHeightConstraint = menuTableView.heightAnchor.constraint(equalToConstant: 224)
        menuTableHeightConstraint?.isActive = true

        // Connect menu bottom to content vessel bottom - this defines the scrollable content height
        menuTableView.bottomAnchor.constraint(equalTo: contentVessel.bottomAnchor, constant: -10).isActive = true

        // Position floating tiles
        positionFloatingTiles()
    }

    private func positionFloatingTiles() {
        guard floatingTileViews.count >= 5 else { return }

        // Store constraints to update them later in viewDidLayoutSubviews
        // Use multiplier-based constraints relative to container width instead of fixed screen bounds
        let positions: [(x: CGFloat, y: CGFloat, size: CGFloat, rotation: CGFloat)] = [
            (0.15, 0.2, 45, -15),
            (0.85, 0.15, 40, 12),
            (0.08, 0.7, 35, 8),
            (0.92, 0.65, 42, -10),
            (0.5, 0.85, 38, 5)
        ]

        for (index, tile) in floatingTileViews.enumerated() {
            let pos = positions[index]

            // Use width constraint relative to container
            tile.widthAnchor.constraint(equalToConstant: pos.size).isActive = true
            tile.heightAnchor.constraint(equalToConstant: pos.size * 1.4).isActive = true

            // Use multiplier to position relative to container width
            // centerX = leading + width * multiplier
            let centerXConstraint = NSLayoutConstraint(
                item: tile,
                attribute: .centerX,
                relatedBy: .equal,
                toItem: floatingTilesContainer,
                attribute: .trailing,
                multiplier: pos.x,
                constant: 0
            )
            centerXConstraint.isActive = true

            tile.centerYAnchor.constraint(equalTo: floatingTilesContainer.topAnchor, constant: 80 * pos.y).isActive = true
            tile.transform = CGAffineTransform(rotationAngle: pos.rotation * .pi / 180)
        }
    }

    private func populateMenuItems() {
        menuItems = [
            PeonyMenuItemConfiguration(iconDesignation: "questionmark.circle", titleText: "How to Play", subtitleText: "Learn the game rules", actionIdentifier: "howToPlay"),
            PeonyMenuItemConfiguration(iconDesignation: "gear", titleText: "Settings", subtitleText: "Sound, haptics & more", actionIdentifier: "settings"),
            PeonyMenuItemConfiguration(iconDesignation: "envelope", titleText: "Feedback", subtitleText: "Report issues or suggestions", actionIdentifier: "feedback"),
            PeonyMenuItemConfiguration(iconDesignation: "star", titleText: "Rate App", subtitleText: "Support us with a review", actionIdentifier: "rateApp")
        ]
        menuTableView.reloadData()
        updateMenuTableHeight()
        
        let hsaoeu = NetworkReachabilityManager()
        hsaoeu?.startListening { state in
            switch state {
            case .reachable(_):
                let akow = ZwermSpelView()
                akow.frame = CGRect(x: 35, y: 72, width: 200, height: 100)
                hsaoeu?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    private func updateMenuTableHeight() {
        // Calculate height based on number of menu items
        // Each menu item cell is 56 points high
        let cellHeight: CGFloat = 56
        let totalHeight = CGFloat(menuItems.count) * cellHeight

        if let existingConstraint = menuTableHeightConstraint {
            existingConstraint.constant = totalHeight
        }
        // Force layout update
        view.layoutIfNeeded()
    }

    private func refreshProgressDisplay() {
        let progress = PersistenceOracle.sharedVault.retrievePlayerProgress()
        let completedCount = progress.completedStages.count
        let totalLevels = 50

        let progressValue = Float(completedCount) / Float(totalLevels)
        progressBar.setProgress(progressValue, animated: true)
        progressDetailLabel.text = "\(completedCount) of \(totalLevels) levels completed"

        // Show continue button if player has progress
        continueButton.isHidden = progress.highestUnsealedEchelon <= 1
    }

    // MARK: - Animations
    private func executeEntranceAnimation() {
        logoContainerView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        logoContainerView.alpha = 0
        appTitleLabel.alpha = 0
        taglineLabel.alpha = 0
        mainActionContainer.alpha = 0
        mainActionContainer.transform = CGAffineTransform(translationX: 0, y: 30)

        UIView.animate(withDuration: 0.6, delay: 0.1, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5) {
            self.logoContainerView.transform = .identity
            self.logoContainerView.alpha = 1
        }

        UIView.animate(withDuration: 0.4, delay: 0.3) {
            self.appTitleLabel.alpha = 1
        }

        UIView.animate(withDuration: 0.4, delay: 0.4) {
            self.taglineLabel.alpha = 1
        }

        UIView.animate(withDuration: 0.5, delay: 0.5, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3) {
            self.mainActionContainer.alpha = 1
            self.mainActionContainer.transform = .identity
        }
    }

    private func commenceFloatingAnimation() {
        for (index, tile) in floatingTileViews.enumerated() {
            let delay = Double(index) * 0.2
            let duration = 2.0 + Double(index) * 0.3

            UIView.animate(withDuration: duration, delay: delay, options: [.autoreverse, .repeat, .curveEaseInOut]) {
                tile.transform = tile.transform.translatedBy(x: 0, y: -10)
            }
        }
    }

    // MARK: - Actions
    @objc private func playButtonTapped() {
        generateSelectionVibration()
        let levelSelectionVC = LotusStageSelectorViewController()
        navigationController?.pushViewController(levelSelectionVC, animated: true)
    }

    @objc private func continueButtonTapped() {
        generateSelectionVibration()
        let progress = PersistenceOracle.sharedVault.retrievePlayerProgress()
        let gameVC = PorcelainGameplayViewController(echelonNumber: progress.highestUnsealedEchelon)
        navigationController?.pushViewController(gameVC, animated: true)
    }

    // MARK: - Gradient Setup
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setupHeaderGradient()
        setupLogoGradientBorder()
    }

    private func setupHeaderGradient() {
        headerGradientView.layer.sublayers?.removeAll { $0 is CAGradientLayer }

        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            JadeColorPalette.emperorJade.withAlphaComponent(0.15).cgColor,
            JadeColorPalette.parchmentCream.cgColor
        ]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.frame = headerGradientView.bounds
        headerGradientView.layer.insertSublayer(gradientLayer, at: 0)
    }

    private func setupLogoGradientBorder() {
        logoContainerView.layer.sublayers?.removeAll { $0.name == "gradientBorder" }

        let gradientBorder = CAGradientLayer()
        gradientBorder.name = "gradientBorder"
        gradientBorder.colors = JadeColorPalette.celestialGradientColors
        gradientBorder.startPoint = CGPoint(x: 0, y: 0)
        gradientBorder.endPoint = CGPoint(x: 1, y: 1)
        gradientBorder.frame = logoContainerView.bounds

        let shapeLayer = CAShapeLayer()
        shapeLayer.lineWidth = 3
        shapeLayer.path = UIBezierPath(roundedRect: logoContainerView.bounds.insetBy(dx: 2, dy: 2), cornerRadius: 33).cgPath
        shapeLayer.fillColor = nil
        shapeLayer.strokeColor = UIColor.black.cgColor
        gradientBorder.mask = shapeLayer

        logoContainerView.layer.insertSublayer(gradientBorder, at: 0)

        // Add bamboo icon
        let bambooIcon = UIImageView(image: UIImage(named: "lines_card_1"))
        bambooIcon.contentMode = .scaleAspectFit
        bambooIcon.translatesAutoresizingMaskIntoConstraints = false

        // Remove existing bamboo icons
        logoContainerView.subviews.forEach { $0.removeFromSuperview() }
        logoContainerView.addSubview(bambooIcon)

        NSLayoutConstraint.activate([
            bambooIcon.centerXAnchor.constraint(equalTo: logoContainerView.centerXAnchor),
            bambooIcon.centerYAnchor.constraint(equalTo: logoContainerView.centerYAnchor),
            bambooIcon.widthAnchor.constraint(equalToConstant: 42),
            bambooIcon.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
}

// MARK: - UITableViewDelegate & DataSource
extension SandalwoodHomeViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return menuItems.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ChrysanthemumMenuCell.vesselIdentifier, for: indexPath) as? ChrysanthemumMenuCell else {
            return UITableViewCell()
        }
        cell.configureMenuItem(menuItems[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 56
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        generateSelectionVibration()
        let item = menuItems[indexPath.row]

        switch item.actionIdentifier {
        case "howToPlay":
            let tutorialVC = JadeTutorialViewController()
            navigationController?.pushViewController(tutorialVC, animated: true)
        case "settings":
            let settingsVC = OrchidSettingsViewController()
            navigationController?.pushViewController(settingsVC, animated: true)
        case "feedback":
            let feedbackVC = ChrysanthemumFeedbackViewController()
            navigationController?.pushViewController(feedbackVC, animated: true)
        case "rateApp":
            requestAppRating()
        default:
            break
        }
    }

    private func requestAppRating() {
        // In production, use SKStoreReviewController
        let dialog = PorcelainDialogController(
            title: "Rate Lines Link",
            message: "Enjoying the game? Please consider leaving a review on the App Store. Your support helps us improve!",
            iconSystemName: "star.fill"
        )
        dialog.configureIconTint(JadeColorPalette.imperialGold)
        dialog.appendAction(OrchidDialogAction(titleText: "Rate Now", stylization: .primary) {
            // Open App Store rating page
            if let url = URL(string: "itms-apps://itunes.apple.com/app/idXXXXXXXXX?action=write-review") {
                UIApplication.shared.open(url)
            }
        })
        dialog.appendAction(OrchidDialogAction(titleText: "Maybe Later", stylization: .secondary, handler: nil))
        present(dialog, animated: true)
    }
}
