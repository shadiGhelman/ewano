//
//  HeaderView.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import UIKit

class HeaderView: UICollectionReusableView {
    static let headerIdentifier = "CategoryHeader"
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.header.font
        label.textColor = .boldGrey
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let seeAllButton: UIButton = {
        let button = UIButton(type: .system)
        button.titleLabel?.font = AppFont.body.font
        button.setTitleColor(.persianGreen, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    // MARK: - Setup

    private func setupView() {
        addSubview(titleLabel)
        addSubview(seeAllButton)
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: 16
            ),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            seeAllButton.heightAnchor.constraint(equalToConstant: 24),
        ])
        NSLayoutConstraint.activate([
            seeAllButton.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -16
            ),
            seeAllButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            seeAllButton.heightAnchor.constraint(equalToConstant: 16),
        ])
    }

    func config(title: String, buttonText: String) {
        titleLabel.text = title
        seeAllButton.setTitle(buttonText, for: [])
    }
}
