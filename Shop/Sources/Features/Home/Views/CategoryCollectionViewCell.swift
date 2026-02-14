//
//  CategoryCollectionViewCell.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Kingfisher
import SwiftUI
import UIKit

final class CategoryCollectionViewCell: UICollectionViewCell {

    static let identifier = "CategoryCollectionViewCell"

    // MARK: - Views

    private let circleView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(.primaryLightestGreen)
        view.layer.borderWidth = 1

        view.layer.borderColor = UIColor.primaryLightGreen.cgColor
        view.layer.cornerRadius = 36
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.body.font
        label.textAlignment = .center
        label.numberOfLines = 2
        label.textColor = .boldGrey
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
        contentView.addSubview(circleView)
        circleView.addSubview(imageView)
        contentView.addSubview(titleLabel)

        NSLayoutConstraint.activate([

            // Circle
            circleView.topAnchor.constraint(equalTo: contentView.topAnchor),
            circleView.centerXAnchor.constraint(
                equalTo: contentView.centerXAnchor
            ),
            circleView.widthAnchor.constraint(equalToConstant: 72),
            circleView.heightAnchor.constraint(equalTo: circleView.widthAnchor),

            // Image
            imageView.centerXAnchor.constraint(
                equalTo: circleView.centerXAnchor
            ),
            imageView.centerYAnchor.constraint(
                equalTo: circleView.centerYAnchor
            ),
            imageView.widthAnchor.constraint(equalToConstant: 50),
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor),

            // Title
            titleLabel.topAnchor.constraint(
                equalTo: circleView.bottomAnchor,
                constant: 4
            ),
            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),
            titleLabel.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor
            ),
        ])
        circleView.clipsToBounds = true
    }

    // MARK: - Configure

    func configure(image: String?, title: String) {

        imageView.kf.setImage(with: URL.init(string: image ?? ""))
        titleLabel.text = title
    }
}
