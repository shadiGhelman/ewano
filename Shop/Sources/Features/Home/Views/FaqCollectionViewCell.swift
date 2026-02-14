//
//  FaqCollectionViewCell.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/24/1404 AP.
//

import UIKit

class FaqCollectionViewCell: UICollectionViewCell {

    static let identifier = "FaqCollectionViewCell"

    let titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .boldGrey
        label.font = AppFont.body.font
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    let descriptionLabel: UILabel = {
        let label = UILabel()
        label.textColor = .mediumGray
        label.numberOfLines = 0
        label.font = AppFont.paragraph.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    let hStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .center
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    let arrowImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .downMore
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    func setupUI() {
        contentView.addSubview(mainStackView)
        NSLayoutConstraint.activate(
            [
                mainStackView.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                    constant: 16
                ),
                mainStackView.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor,
                    constant: -16
                ),
                mainStackView.topAnchor.constraint(
                    equalTo: contentView.topAnchor,
                    constant: 12
                ),
                mainStackView.bottomAnchor.constraint(
                    equalTo: contentView.bottomAnchor,
                    constant: -12
                ),

                arrowImageView.heightAnchor.constraint(equalToConstant: 16),
                arrowImageView.widthAnchor.constraint(equalToConstant: 16),

            ])

        hStackView.addArrangedSubview(titleLabel)
        hStackView.addArrangedSubview(arrowImageView)
        mainStackView.addArrangedSubview(hStackView)
        mainStackView.addArrangedSubview(descriptionLabel)

    }

    func config(title: String, description: String, showDescription: Bool) {
        descriptionLabel.isHidden = !showDescription
        descriptionLabel.text = description
        arrowImageView.image = showDescription ? .upMore : .downMore
        titleLabel.text = title
    }

}
