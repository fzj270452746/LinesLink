//
//  BambooLevelCell.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Level Cell
final class BambooLevelCell: UICollectionViewCell, TerracottaReusableView {

    // MARK: - Properties
    private let containerVessel: UIView = UIView()
    private let levelNumeral: UILabel = UILabel()
    private let lockIconView: UIImageView = UIImageView()
    private let completionBadge: UIView = UIView()
    private let checkmarkIcon: UIImageView = UIImageView()
    private let gradientStratum: CAGradientLayer = CAGradientLayer()

    private var isUnsealed: Bool = false
    private var isConquered: Bool = false

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    // MARK: - Lifecycle
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientStratum.frame = containerVessel.bounds
        containerVessel.layer.cornerRadius = 16
        gradientStratum.cornerRadius = 16
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        levelNumeral.text = nil
        lockIconView.isHidden = true
        completionBadge.isHidden = true
    }

    // MARK: - Setup
    private func establishFoundation() {
        contentView.backgroundColor = .clear

        containerVessel.backgroundColor = JadeColorPalette.silkIvory
        containerVessel.layer.cornerRadius = 16
        containerVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        containerVessel.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerVessel.layer.shadowRadius = 8
        containerVessel.layer.shadowOpacity = 0.15
        containerVessel.translatesAutoresizingMaskIntoConstraints = false

        gradientStratum.colors = JadeColorPalette.celestialGradientColors
        gradientStratum.startPoint = CGPoint(x: 0, y: 0)
        gradientStratum.endPoint = CGPoint(x: 1, y: 1)
        gradientStratum.cornerRadius = 16

        levelNumeral.font = MahjongTypography.levelNumberFont()
        levelNumeral.textColor = JadeColorPalette.moonlightWhite
        levelNumeral.textAlignment = .center
        levelNumeral.translatesAutoresizingMaskIntoConstraints = false

        let lockConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium)
        lockIconView.image = UIImage(systemName: "lock.fill", withConfiguration: lockConfig)
        lockIconView.tintColor = JadeColorPalette.scrollTextGray
        lockIconView.contentMode = .scaleAspectFit
        lockIconView.isHidden = true
        lockIconView.translatesAutoresizingMaskIntoConstraints = false

        completionBadge.backgroundColor = JadeColorPalette.imperialGold
        completionBadge.layer.cornerRadius = 12
        completionBadge.isHidden = true
        completionBadge.translatesAutoresizingMaskIntoConstraints = false

        let checkConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .bold)
        checkmarkIcon.image = UIImage(systemName: "checkmark", withConfiguration: checkConfig)
        checkmarkIcon.tintColor = JadeColorPalette.moonlightWhite
        checkmarkIcon.contentMode = .scaleAspectFit
        checkmarkIcon.translatesAutoresizingMaskIntoConstraints = false
    }

    private func arrangeComponents() {
        contentView.addSubview(containerVessel)
        containerVessel.layer.insertSublayer(gradientStratum, at: 0)
        containerVessel.addSubview(levelNumeral)
        containerVessel.addSubview(lockIconView)
        containerVessel.addSubview(completionBadge)
        completionBadge.addSubview(checkmarkIcon)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            containerVessel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            containerVessel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            containerVessel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            containerVessel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),

            levelNumeral.centerXAnchor.constraint(equalTo: containerVessel.centerXAnchor),
            levelNumeral.centerYAnchor.constraint(equalTo: containerVessel.centerYAnchor),

            lockIconView.centerXAnchor.constraint(equalTo: containerVessel.centerXAnchor),
            lockIconView.centerYAnchor.constraint(equalTo: containerVessel.centerYAnchor),
            lockIconView.widthAnchor.constraint(equalToConstant: 28),
            lockIconView.heightAnchor.constraint(equalToConstant: 28),

            completionBadge.topAnchor.constraint(equalTo: containerVessel.topAnchor, constant: -6),
            completionBadge.trailingAnchor.constraint(equalTo: containerVessel.trailingAnchor, constant: 6),
            completionBadge.widthAnchor.constraint(equalToConstant: 24),
            completionBadge.heightAnchor.constraint(equalToConstant: 24),

            checkmarkIcon.centerXAnchor.constraint(equalTo: completionBadge.centerXAnchor),
            checkmarkIcon.centerYAnchor.constraint(equalTo: completionBadge.centerYAnchor),
            checkmarkIcon.widthAnchor.constraint(equalToConstant: 14),
            checkmarkIcon.heightAnchor.constraint(equalToConstant: 14)
        ])
    }

    // MARK: - Configuration
    func configureCellState(levelNumber: Int, isUnsealed: Bool, isConquered: Bool) {
        self.isUnsealed = isUnsealed
        self.isConquered = isConquered

        levelNumeral.text = "\(levelNumber)"

        if isUnsealed {
            // Show gradient background for unlocked levels
            gradientStratum.isHidden = false
            gradientStratum.frame = containerVessel.bounds
            levelNumeral.isHidden = false
            levelNumeral.textColor = JadeColorPalette.moonlightWhite
            levelNumeral.font = UIFont.systemFont(ofSize: 22, weight: .bold)
            lockIconView.isHidden = true
            containerVessel.backgroundColor = JadeColorPalette.emperorJade
            containerVessel.layer.borderWidth = 0
            containerVessel.layer.shadowOpacity = 0.25

            if isConquered {
                completionBadge.isHidden = false
            } else {
                completionBadge.isHidden = true
            }
        } else {
            // Show locked state
            gradientStratum.isHidden = true
            levelNumeral.isHidden = true
            lockIconView.isHidden = false
            completionBadge.isHidden = true
            containerVessel.backgroundColor = JadeColorPalette.silkIvory
            containerVessel.layer.borderWidth = 0
            containerVessel.layer.shadowOpacity = 0.1
        }

        // Force layout update
        setNeedsLayout()
        layoutIfNeeded()
    }

    // MARK: - Touch Handling
    override var isHighlighted: Bool {
        didSet {
            guard isUnsealed else { return }

            UIView.animate(withDuration: 0.1) {
                self.containerVessel.transform = self.isHighlighted ?
                    CGAffineTransform(scaleX: 0.92, y: 0.92) : .identity
            }
        }
    }
}

// MARK: - Menu Item Cell
final class ChrysanthemumMenuCell: UITableViewCell, TerracottaReusableView {

    // MARK: - Properties
    private let containerVessel: UIView = UIView()
    private let iconEnclosure: UIView = UIView()
    private let iconImageView: UIImageView = UIImageView()
    private let titleInscription: UILabel = UILabel()
    private let subtitleInscription: UILabel = UILabel()
    private let chevronIcon: UIImageView = UIImageView()

    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
        arrangeComponents()
        configureConstraints()
    }

    // MARK: - Setup
    private func establishFoundation() {
        backgroundColor = .clear
        selectionStyle = .none

        containerVessel.backgroundColor = JadeColorPalette.moonlightWhite
        containerVessel.layer.cornerRadius = 16
        containerVessel.layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        containerVessel.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerVessel.layer.shadowRadius = 6
        containerVessel.layer.shadowOpacity = 0.1
        containerVessel.translatesAutoresizingMaskIntoConstraints = false

        iconEnclosure.backgroundColor = JadeColorPalette.emperorJade.withAlphaComponent(0.12)
        iconEnclosure.layer.cornerRadius = 16
        iconEnclosure.translatesAutoresizingMaskIntoConstraints = false

        iconImageView.tintColor = JadeColorPalette.emperorJade
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        titleInscription.font = MahjongTypography.dynastyFont(size: 17, weight: .semibold)
        titleInscription.textColor = JadeColorPalette.calligraphyInk
        titleInscription.translatesAutoresizingMaskIntoConstraints = false

        subtitleInscription.font = MahjongTypography.captionFont()
        subtitleInscription.textColor = JadeColorPalette.scrollTextGray
        subtitleInscription.translatesAutoresizingMaskIntoConstraints = false

        let chevronConfig = UIImage.SymbolConfiguration(pointSize: 14, weight: .semibold)
        chevronIcon.image = UIImage(systemName: "chevron.right", withConfiguration: chevronConfig)
        chevronIcon.tintColor = JadeColorPalette.scrollTextGray
        chevronIcon.contentMode = .scaleAspectFit
        chevronIcon.translatesAutoresizingMaskIntoConstraints = false
    }

    private func arrangeComponents() {
        contentView.addSubview(containerVessel)
        containerVessel.addSubview(iconEnclosure)
        iconEnclosure.addSubview(iconImageView)
        containerVessel.addSubview(titleInscription)
        containerVessel.addSubview(subtitleInscription)
        containerVessel.addSubview(chevronIcon)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            containerVessel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 3),
            containerVessel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerVessel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerVessel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -3),

            iconEnclosure.leadingAnchor.constraint(equalTo: containerVessel.leadingAnchor, constant: 10),
            iconEnclosure.centerYAnchor.constraint(equalTo: containerVessel.centerYAnchor),
            iconEnclosure.widthAnchor.constraint(equalToConstant: 32),
            iconEnclosure.heightAnchor.constraint(equalToConstant: 32),

            iconImageView.centerXAnchor.constraint(equalTo: iconEnclosure.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconEnclosure.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 16),
            iconImageView.heightAnchor.constraint(equalToConstant: 16),

            titleInscription.leadingAnchor.constraint(equalTo: iconEnclosure.trailingAnchor, constant: 10),
            titleInscription.topAnchor.constraint(equalTo: containerVessel.topAnchor, constant: 8),
            titleInscription.trailingAnchor.constraint(lessThanOrEqualTo: chevronIcon.leadingAnchor, constant: -8),

            subtitleInscription.leadingAnchor.constraint(equalTo: titleInscription.leadingAnchor),
            subtitleInscription.topAnchor.constraint(equalTo: titleInscription.bottomAnchor, constant: 1),
            subtitleInscription.trailingAnchor.constraint(lessThanOrEqualTo: chevronIcon.leadingAnchor, constant: -8),
            subtitleInscription.bottomAnchor.constraint(equalTo: containerVessel.bottomAnchor, constant: -8),

            chevronIcon.trailingAnchor.constraint(equalTo: containerVessel.trailingAnchor, constant: -10),
            chevronIcon.centerYAnchor.constraint(equalTo: containerVessel.centerYAnchor),
            chevronIcon.widthAnchor.constraint(equalToConstant: 10),
            chevronIcon.heightAnchor.constraint(equalToConstant: 14)
        ])
    }

    // MARK: - Configuration
    func configureMenuItem(_ item: PeonyMenuItemConfiguration) {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 14, weight: .medium)
        iconImageView.image = UIImage(systemName: item.iconDesignation, withConfiguration: iconConfig)
        titleInscription.text = item.titleText
        subtitleInscription.text = item.subtitleText
        subtitleInscription.isHidden = item.subtitleText == nil
    }

    // MARK: - Touch Handling
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)

        UIView.animate(withDuration: 0.1) {
            self.containerVessel.transform = highlighted ?
                CGAffineTransform(scaleX: 0.97, y: 0.97) : .identity
            self.containerVessel.backgroundColor = highlighted ?
                JadeColorPalette.silkIvory : JadeColorPalette.moonlightWhite
        }
    }
}
