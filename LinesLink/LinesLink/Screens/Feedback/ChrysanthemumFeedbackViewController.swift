//
//  ChrysanthemumFeedbackViewController.swift
//  LinesLink
//
//  Created by Assistant on 12/16/25.
//

import UIKit
import MessageUI

// MARK: - Feedback View Controller
final class ChrysanthemumFeedbackViewController: UIViewController, CeladonHapticFeedbackProvider {

    // MARK: - Properties
    private let headerVessel: UIView = UIView()
    private let backButton: JadeIconButton = JadeIconButton()
    private let titleLabel: UILabel = UILabel()

    private let scrollVessel: UIScrollView = UIScrollView()
    private let contentVessel: UIView = UIView()

    private let categoryLabel: UILabel = UILabel()
    private let categorySegmentedControl: UISegmentedControl = UISegmentedControl()

    private let messageLabel: UILabel = UILabel()
    private let messageTextView: UITextView = UITextView()
    private let characterCountLabel: UILabel = UILabel()

    private let submitButton: CeladonGradientButton = CeladonGradientButton()

    private let maxCharacters: Int = 500
    private var selectedCategory: ChrysanthemumFeedbackCategory = .generalFeedback

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        establishFoundation()
        arrangeComponents()
        configureConstraints()
        setupKeyboardHandling()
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

        titleLabel.text = "Feedback"
        titleLabel.font = MahjongTypography.headlineFont()
        titleLabel.textColor = JadeColorPalette.calligraphyInk
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        scrollVessel.showsVerticalScrollIndicator = false
        scrollVessel.translatesAutoresizingMaskIntoConstraints = false

        contentVessel.translatesAutoresizingMaskIntoConstraints = false

        // Category Section
        categoryLabel.text = "Category"
        categoryLabel.font = MahjongTypography.dynastyFont(size: 14, weight: .semibold)
        categoryLabel.textColor = JadeColorPalette.calligraphyInk
        categoryLabel.translatesAutoresizingMaskIntoConstraints = false

        let categories = ChrysanthemumFeedbackCategory.allCases.map { $0.rawValue }
        categorySegmentedControl.removeAllSegments()
        for (index, category) in categories.enumerated() {
            categorySegmentedControl.insertSegment(withTitle: category, at: index, animated: false)
        }
        categorySegmentedControl.selectedSegmentIndex = 2 // General Feedback
        categorySegmentedControl.selectedSegmentTintColor = JadeColorPalette.emperorJade
        categorySegmentedControl.setTitleTextAttributes([
            .foregroundColor: JadeColorPalette.scrollTextGray,
            .font: MahjongTypography.captionFont()
        ], for: .normal)
        categorySegmentedControl.setTitleTextAttributes([
            .foregroundColor: JadeColorPalette.moonlightWhite,
            .font: MahjongTypography.captionFont()
        ], for: .selected)
        categorySegmentedControl.addTarget(self, action: #selector(categoryChanged), for: .valueChanged)
        categorySegmentedControl.translatesAutoresizingMaskIntoConstraints = false

        // Message Section
        messageLabel.text = "Your Message"
        messageLabel.font = MahjongTypography.dynastyFont(size: 14, weight: .semibold)
        messageLabel.textColor = JadeColorPalette.calligraphyInk
        messageLabel.translatesAutoresizingMaskIntoConstraints = false

        messageTextView.font = MahjongTypography.bodyFont()
        messageTextView.textColor = JadeColorPalette.calligraphyInk
        messageTextView.backgroundColor = JadeColorPalette.moonlightWhite
        messageTextView.layer.cornerRadius = 12
        messageTextView.layer.borderWidth = 1
        messageTextView.layer.borderColor = JadeColorPalette.silkIvory.cgColor
        messageTextView.textContainerInset = UIEdgeInsets(top: 16, left: 12, bottom: 16, right: 12)
        messageTextView.delegate = self
        messageTextView.translatesAutoresizingMaskIntoConstraints = false

        characterCountLabel.text = "0/\(maxCharacters)"
        characterCountLabel.font = MahjongTypography.captionFont()
        characterCountLabel.textColor = JadeColorPalette.scrollTextGray
        characterCountLabel.textAlignment = .right
        characterCountLabel.translatesAutoresizingMaskIntoConstraints = false

        // Submit Button
        submitButton.setTitle("Submit Feedback", for: .normal)
        submitButton.addTarget(self, action: #selector(submitButtonTapped), for: .touchUpInside)
        submitButton.isEnabled = false
        submitButton.alpha = 0.5
        submitButton.translatesAutoresizingMaskIntoConstraints = false

        // Tap gesture to dismiss keyboard
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    private func arrangeComponents() {
        view.addSubview(headerVessel)
        headerVessel.addSubview(backButton)
        headerVessel.addSubview(titleLabel)

        view.addSubview(scrollVessel)
        scrollVessel.addSubview(contentVessel)

        contentVessel.addSubview(categoryLabel)
        contentVessel.addSubview(categorySegmentedControl)
        contentVessel.addSubview(messageLabel)
        contentVessel.addSubview(messageTextView)
        contentVessel.addSubview(characterCountLabel)
        contentVessel.addSubview(submitButton)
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

            contentVessel.topAnchor.constraint(equalTo: scrollVessel.topAnchor),
            contentVessel.leadingAnchor.constraint(equalTo: scrollVessel.leadingAnchor),
            contentVessel.trailingAnchor.constraint(equalTo: scrollVessel.trailingAnchor),
            contentVessel.bottomAnchor.constraint(equalTo: scrollVessel.bottomAnchor),
            contentVessel.widthAnchor.constraint(equalTo: scrollVessel.widthAnchor),

            categoryLabel.topAnchor.constraint(equalTo: contentVessel.topAnchor, constant: 24),
            categoryLabel.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),

            categorySegmentedControl.topAnchor.constraint(equalTo: categoryLabel.bottomAnchor, constant: 12),
            categorySegmentedControl.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),
            categorySegmentedControl.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),
            categorySegmentedControl.heightAnchor.constraint(equalToConstant: 36),

            messageLabel.topAnchor.constraint(equalTo: categorySegmentedControl.bottomAnchor, constant: 24),
            messageLabel.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),

            messageTextView.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 12),
            messageTextView.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),
            messageTextView.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),
            messageTextView.heightAnchor.constraint(equalToConstant: 200),

            characterCountLabel.topAnchor.constraint(equalTo: messageTextView.bottomAnchor, constant: 8),
            characterCountLabel.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),

            submitButton.topAnchor.constraint(equalTo: characterCountLabel.bottomAnchor, constant: 32),
            submitButton.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),
            submitButton.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),
            submitButton.heightAnchor.constraint(equalToConstant: MahjongDimensions.buttonHeight),
            submitButton.bottomAnchor.constraint(equalTo: contentVessel.bottomAnchor, constant: -40)
        ])
    }

    private func setupKeyboardHandling() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        generateSelectionVibration()
        navigationController?.popViewController(animated: true)
    }

    @objc private func categoryChanged() {
        generateSelectionVibration()
        let index = categorySegmentedControl.selectedSegmentIndex
        selectedCategory = ChrysanthemumFeedbackCategory.allCases[index]
    }

    @objc private func submitButtonTapped() {
        generateSelectionVibration()
        dismissKeyboard()

        // In production, you would send this to your backend
        let feedbackText = messageTextView.text ?? ""

        if MFMailComposeViewController.canSendMail() {
            let mailVC = MFMailComposeViewController()
            mailVC.mailComposeDelegate = self
            mailVC.setToRecipients(["feedback@lineslink.app"])
            mailVC.setSubject("[\(selectedCategory.rawValue)] Lines Link Feedback")
            mailVC.setMessageBody(feedbackText, isHTML: false)
            present(mailVC, animated: true)
        } else {
            showFeedbackSuccessDialog()
        }
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }
        let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyboardFrame.height, right: 0)
        scrollVessel.contentInset = contentInsets
        scrollVessel.scrollIndicatorInsets = contentInsets
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollVessel.contentInset = .zero
        scrollVessel.scrollIndicatorInsets = .zero
    }

    private func updateSubmitButtonState() {
        let hasText = !(messageTextView.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true)
        submitButton.isEnabled = hasText
        submitButton.alpha = hasText ? 1.0 : 0.5
    }

    private func showFeedbackSuccessDialog() {
        let dialog = PorcelainDialogController(
            title: "Thank You!",
            message: "Your feedback has been received. We appreciate you taking the time to help us improve Lines Link.",
            iconSystemName: "heart.fill"
        )
        dialog.configureIconTint(JadeColorPalette.cinnabarRed)
        dialog.appendAction(OrchidDialogAction(titleText: "Done", stylization: .primary) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        })
        present(dialog, animated: true)
    }
}

// MARK: - UITextViewDelegate
extension ChrysanthemumFeedbackViewController: UITextViewDelegate {

    func textViewDidChange(_ textView: UITextView) {
        let currentCount = textView.text?.count ?? 0
        characterCountLabel.text = "\(currentCount)/\(maxCharacters)"

        if currentCount > maxCharacters {
            characterCountLabel.textColor = JadeColorPalette.cinnabarRed
        } else {
            characterCountLabel.textColor = JadeColorPalette.scrollTextGray
        }

        updateSubmitButtonState()
    }

    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let currentText = textView.text ?? ""
        guard let stringRange = Range(range, in: currentText) else { return false }
        let updatedText = currentText.replacingCharacters(in: stringRange, with: text)
        return updatedText.count <= maxCharacters + 50 // Allow slight overflow for better UX
    }

    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.layer.borderColor = JadeColorPalette.emperorJade.cgColor
        textView.layer.borderWidth = 2
    }

    func textViewDidEndEditing(_ textView: UITextView) {
        textView.layer.borderColor = JadeColorPalette.silkIvory.cgColor
        textView.layer.borderWidth = 1
    }
}

// MARK: - MFMailComposeViewControllerDelegate
extension ChrysanthemumFeedbackViewController: MFMailComposeViewControllerDelegate {

    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true) { [weak self] in
            if result == .sent {
                self?.showFeedbackSuccessDialog()
            }
        }
    }
}
