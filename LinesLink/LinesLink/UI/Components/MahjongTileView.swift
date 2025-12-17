//
//  MahjongTileView.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit

// MARK: - Mahjong Tile View
final class CeladonTileView: UIView {

    // MARK: - Properties
    private let tileImageView: UIImageView = UIImageView()
    private let glowLayer: CALayer = CALayer()

    var tileEntity: BambooTileEntity? {
        didSet {
            updateTileAppearance()
        }
    }

    var isSelectedTile: Bool = false {
        didSet {
            updateSelectionState()
        }
    }

    var isConnected: Bool = false {
        didSet {
            updateConnectionState()
        }
    }

    var tapHandler: ((CeladonTileView) -> Void)?

    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        establishFoundation()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishFoundation()
    }

    // MARK: - Lifecycle
    override func layoutSubviews() {
        super.layoutSubviews()
        updateLayerFrames()
    }

    // MARK: - Setup
    private func establishFoundation() {
        backgroundColor = .clear

        // Configure glow layer
        glowLayer.backgroundColor = JadeColorPalette.emperorJade.cgColor
        glowLayer.opacity = 0
        layer.insertSublayer(glowLayer, at: 0)

        // Configure tile image
        tileImageView.contentMode = .scaleAspectFit
        tileImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(tileImageView)

        NSLayoutConstraint.activate([
            tileImageView.topAnchor.constraint(equalTo: topAnchor),
            tileImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tileImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tileImageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        // Add shadow
        layer.shadowColor = JadeColorPalette.shadowUmbra.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.25

        // Add tap gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tileTapped))
        addGestureRecognizer(tapGesture)
        isUserInteractionEnabled = true
    }

    private func updateLayerFrames() {
        let expandedBounds = bounds.insetBy(dx: -4, dy: -4)
        glowLayer.frame = expandedBounds
        glowLayer.cornerRadius = expandedBounds.width / 2
    }

    // MARK: - Update Methods
    private func updateTileAppearance() {
        guard let entity = tileEntity else {
            tileImageView.image = nil
            return
        }
        tileImageView.image = UIImage(named: entity.assetDesignation)
    }

    private func updateSelectionState() {
        // Only use scale animation for selection, no ring border
        UIView.animate(withDuration: 0.2) {
            self.transform = self.isSelectedTile ?
                CGAffineTransform(scaleX: 1.15, y: 1.15) : .identity
            self.layer.shadowOpacity = self.isSelectedTile ? 0.4 : 0.25
            self.layer.shadowRadius = self.isSelectedTile ? 12 : 8
        }
    }

    private func updateConnectionState() {
        if isConnected {
            glowLayer.opacity = 0.3
            commenceConnectionGlow()
        } else {
            glowLayer.opacity = 0
            glowLayer.removeAnimation(forKey: "glowAnimation")
        }
    }

    // MARK: - Animations
    private func commenceConnectionGlow() {
        let glowAnimation = CABasicAnimation(keyPath: "opacity")
        glowAnimation.fromValue = 0.3
        glowAnimation.toValue = 0.1
        glowAnimation.duration = 1.0
        glowAnimation.autoreverses = true
        glowAnimation.repeatCount = .infinity
        glowLayer.add(glowAnimation, forKey: "glowAnimation")
    }

    func executeSuccessAnimation(completion: (() -> Void)? = nil) {
        UIView.animate(withDuration: 0.15, animations: {
            self.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.5) {
                self.transform = .identity
            } completion: { _ in
                completion?()
            }
        }
    }

    func executeErrorShake() {
        let shakeAnimation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        shakeAnimation.timingFunction = CAMediaTimingFunction(name: .linear)
        shakeAnimation.duration = 0.4
        shakeAnimation.values = [-8, 8, -6, 6, -4, 4, 0]
        layer.add(shakeAnimation, forKey: "shakeAnimation")
    }

    // MARK: - Actions
    @objc private func tileTapped() {
        tapHandler?(self)
    }

    // MARK: - Reset
    func resetTileState() {
        isSelectedTile = false
        isConnected = false
        transform = .identity
    }
}

// MARK: - Connection Line View
final class JadeConnectionLineView: UIView {

    // MARK: - Properties
    private var connectionLines: [CeladonConnectionLine] = []
    private let lineStratum: CAShapeLayer = CAShapeLayer()

    var lineColor: UIColor = JadeColorPalette.connectionLine {
        didSet {
            lineStratum.strokeColor = lineColor.cgColor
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
        backgroundColor = .clear
        isUserInteractionEnabled = false

        lineStratum.fillColor = UIColor.clear.cgColor
        lineStratum.strokeColor = lineColor.cgColor
        lineStratum.lineWidth = MahjongDimensions.connectionLineWidth
        lineStratum.lineCap = .round
        lineStratum.lineJoin = .round
        layer.addSublayer(lineStratum)
    }

    // MARK: - Drawing Methods
    func appendConnection(_ line: CeladonConnectionLine, animated: Bool = true) {
        connectionLines.append(line)
        redrawAllConnections(animated: animated)
    }

    func clearAllConnections(animated: Bool = true) {
        if animated {
            let fadeAnimation = CABasicAnimation(keyPath: "opacity")
            fadeAnimation.fromValue = 1
            fadeAnimation.toValue = 0
            fadeAnimation.duration = 0.2
            fadeAnimation.fillMode = .forwards
            fadeAnimation.isRemovedOnCompletion = false
            lineStratum.add(fadeAnimation, forKey: "fadeOut")

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                self.connectionLines.removeAll()
                self.lineStratum.path = nil
                self.lineStratum.opacity = 1
                self.lineStratum.removeAnimation(forKey: "fadeOut")
            }
        } else {
            connectionLines.removeAll()
            lineStratum.path = nil
        }
    }

    func updateLineColor(_ color: UIColor, animated: Bool = true) {
        if animated {
            let colorAnimation = CABasicAnimation(keyPath: "strokeColor")
            colorAnimation.fromValue = lineStratum.strokeColor
            colorAnimation.toValue = color.cgColor
            colorAnimation.duration = 0.3
            lineStratum.add(colorAnimation, forKey: "colorChange")
        }
        lineStratum.strokeColor = color.cgColor
    }

    private func redrawAllConnections(animated: Bool) {
        let path = UIBezierPath()

        for line in connectionLines {
            path.move(to: line.originCoordinate)
            path.addLine(to: line.terminusCoordinate)
        }

        if animated {
            let pathAnimation = CABasicAnimation(keyPath: "strokeEnd")
            pathAnimation.fromValue = 0
            pathAnimation.toValue = 1
            pathAnimation.duration = 0.3
            lineStratum.add(pathAnimation, forKey: "drawLine")
        }

        lineStratum.path = path.cgPath
    }

    // MARK: - Query Methods
    func retrieveAllConnections() -> [CeladonConnectionLine] {
        return connectionLines
    }

    func connectionCount() -> Int {
        return connectionLines.count
    }
}
