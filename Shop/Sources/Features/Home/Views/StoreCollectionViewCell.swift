//
//  StoreCollectionViewCell.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/23/1404 AP.
//

import Kingfisher
import UIKit

final class StoreCollectionViewCell: UICollectionViewCell {

    static let identifier = "StoreCollectionViewCell"

    // MARK: - Container View
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .inactive
        view.layer.borderColor = UIColor.border.cgColor
        view.layer.cornerRadius = Theme.UI.cornerRadius
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // MARK: - Logo Image
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    // MARK: - Title Label
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 2
        label.font = AppFont.subtitle.font
        label.textColor = .darkGrayShop
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        contentView.addSubview(containerView)
        containerView.addSubview(logoImageView)

        contentView.addSubview(titleLabel)

        NSLayoutConstraint.activate([

            // Container
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 4
            ),
            containerView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -4
            ),
            containerView.heightAnchor.constraint(
                equalTo: containerView.widthAnchor
            ),  // square

            // Logo image
            logoImageView.centerXAnchor.constraint(
                equalTo: containerView.centerXAnchor
            ),
            logoImageView.centerYAnchor.constraint(
                equalTo: containerView.centerYAnchor
            ),
            logoImageView.widthAnchor.constraint(equalToConstant: 50),
            logoImageView.heightAnchor.constraint(equalToConstant: 50),

            titleLabel.topAnchor.constraint(
                equalTo: containerView.bottomAnchor,
                constant: 6
            ),
            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 4
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -4
            ),
            titleLabel.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -4
            ),
        ])
    }

    // MARK: - Configure
    func configure(title: String, image: String) {
        titleLabel.text = title
        if let url = URL(string: image) {
            logoImageView.kf.setImage(with: url)
        }
    }
}
