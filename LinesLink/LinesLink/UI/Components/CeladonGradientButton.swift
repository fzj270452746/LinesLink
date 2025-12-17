//
//  CeladonGradientButton.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Gradient Button
final class CeladonGradientButton: UIButton {

    // MARK: - Properties
    private let gradientStratum: CAGradientLayer = CAGradientLayer()
    private var chromaticPalette: [CGColor] = JadeColorPalette.celestialGradientColors

    var shimmerAnimationEnabled: Bool = false {
        didSet {
            if shimmerAnimationEnabled {
                commenceShimmerAnimation()
            } else {
                terminateShimmerAnimation()
            }
        }
    }

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        establishFoundation()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
    }

    convenience init(chromaticScheme: [CGColor]) {
        self.init(frame: .zero)
        self.chromaticPalette = chromaticScheme
        gradientStratum.colors = chromaticScheme
    }

    // MARK: - Lifecycle
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientStratum.frame = bounds
        gradientStratum.cornerRadius = bounds.height / 2
    }

    // MARK: - Setup
    private func establishFoundation() {
        gradientStratum.colors = chromaticPalette
        gradientStratum.startPoint = CGPoint(x: 0, y: 0.5)
        gradientStratum.endPoint = CGPoint(x: 1, y: 0.5)
        gradientStratum.cornerRadius = MahjongDimensions.buttonCornerRadius

        layer.insertSublayer(gradientStratum, at: 0)
        layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.3

        setTitleColor(JadeColorPalette.moonlightWhite, for: .normal)
        titleLabel?.font = MahjongTypography.buttonFont()

        addTarget(self, action: #selector(buttonDepressed), for: .touchDown)
        addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    // MARK: - Touch Animations
    @objc private func buttonDepressed() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.layer.shadowOpacity = 0.15
        }
    }

    @objc private func buttonReleased() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.5) {
            self.transform = .identity
            self.layer.shadowOpacity = 0.3
        }
    }

    // MARK: - Shimmer Animation
    private func commenceShimmerAnimation() {
        let shimmerAnimation = CABasicAnimation(keyPath: "locations")
        shimmerAnimation.fromValue = [-0.3, -0.15, 0]
        shimmerAnimation.toValue = [1, 1.15, 1.3]
        shimmerAnimation.duration = 1.5
        shimmerAnimation.repeatCount = .infinity

        let shimmerLayer = CAGradientLayer()
        shimmerLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.white.withAlphaComponent(0.3).cgColor,
            UIColor.clear.cgColor
        ]
        shimmerLayer.locations = [-0.3, -0.15, 0]
        shimmerLayer.startPoint = CGPoint(x: 0, y: 0.5)
        shimmerLayer.endPoint = CGPoint(x: 1, y: 0.5)
        shimmerLayer.frame = bounds
        shimmerLayer.cornerRadius = gradientStratum.cornerRadius
        shimmerLayer.name = "ShimmerStratum"

        layer.addSublayer(shimmerLayer)
        shimmerLayer.add(shimmerAnimation, forKey: "shimmerEffect")
    }

    private func terminateShimmerAnimation() {
        layer.sublayers?.removeAll { $0.name == "ShimmerStratum" }
    }

    // MARK: - Public Configuration
    func configureChromatic(palette: [CGColor]) {
        chromaticPalette = palette
        gradientStratum.colors = palette
    }

    func configurePillShape() {
        gradientStratum.cornerRadius = bounds.height / 2
        layer.cornerRadius = bounds.height / 2
    }
}

// MARK: - Icon Button
final class JadeIconButton: UIButton {

    // MARK: - Properties
    private let iconEnclosure: UIView = UIView()
    private let iconImageView: UIImageView = UIImageView()

    var enclosureColor: UIColor = JadeColorPalette.emperorJade.withAlphaComponent(0.15) {
        didSet {
            iconEnclosure.backgroundColor = enclosureColor
        }
    }

    var iconTintColor: UIColor = JadeColorPalette.emperorJade {
        didSet {
            iconImageView.tintColor = iconTintColor
        }
    }

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        establishFoundation()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
    }

    // MARK: - Setup
    private func establishFoundation() {
        iconEnclosure.backgroundColor = enclosureColor
        iconEnclosure.isUserInteractionEnabled = false
        iconEnclosure.translatesAutoresizingMaskIntoConstraints = false
        addSubview(iconEnclosure)

        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = iconTintColor
        iconImageView.isUserInteractionEnabled = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconEnclosure.addSubview(iconImageView)

        NSLayoutConstraint.activate([
            iconEnclosure.topAnchor.constraint(equalTo: topAnchor),
            iconEnclosure.leadingAnchor.constraint(equalTo: leadingAnchor),
            iconEnclosure.trailingAnchor.constraint(equalTo: trailingAnchor),
            iconEnclosure.bottomAnchor.constraint(equalTo: bottomAnchor),

            iconImageView.centerXAnchor.constraint(equalTo: iconEnclosure.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconEnclosure.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalTo: iconEnclosure.widthAnchor, multiplier: 0.5),
            iconImageView.heightAnchor.constraint(equalTo: iconEnclosure.heightAnchor, multiplier: 0.5)
        ])

        addTarget(self, action: #selector(buttonDepressed), for: .touchDown)
        addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        iconEnclosure.layer.cornerRadius = bounds.width / 2
    }

    // MARK: - Configuration
    func configureIcon(systemName: String) {
        let configuration = UIImage.SymbolConfiguration(weight: .medium)
        iconImageView.image = UIImage(systemName: systemName, withConfiguration: configuration)
    }

    func configureIcon(image: UIImage?) {
        iconImageView.image = image
    }

    // MARK: - Touch Animations
    @objc private func buttonDepressed() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }
    }

    @objc private func buttonReleased() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.5) {
            self.transform = .identity
        }
    }
}

// MARK: - Bordered Button
final class LotusOutlineButton: UIButton {

    // MARK: - Properties
    private var borderColorHue: UIColor = JadeColorPalette.emperorJade

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        establishFoundation()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
    }

    // MARK: - Setup
    private func establishFoundation() {
        backgroundColor = .clear
        layer.borderWidth = 2
        layer.borderColor = borderColorHue.cgColor
        layer.cornerRadius = MahjongDimensions.buttonCornerRadius

        setTitleColor(borderColorHue, for: .normal)
        titleLabel?.font = MahjongTypography.buttonFont()

        addTarget(self, action: #selector(buttonDepressed), for: .touchDown)
        addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    // MARK: - Configuration
    func configureBorderHue(_ color: UIColor) {
        borderColorHue = color
        layer.borderColor = color.cgColor
        setTitleColor(color, for: .normal)
    }

    // MARK: - Touch Animations
    @objc private func buttonDepressed() {
        UIView.animate(withDuration: 0.1) {
            self.backgroundColor = self.borderColorHue.withAlphaComponent(0.1)
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }

    @objc private func buttonReleased() {
        UIView.animate(withDuration: 0.2) {
            self.backgroundColor = .clear
            self.transform = .identity
        }
    }
}
