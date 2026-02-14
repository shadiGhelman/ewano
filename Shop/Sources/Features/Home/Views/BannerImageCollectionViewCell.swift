////
////  BannerImageCollectionViewCell.swift
////  Shop
////
////  Created by Shadi Ghelman on 11/23/1404 AP.
////
//

import Kingfisher
import UIKit

class BannerImageCollectionViewCell: UICollectionViewCell {
    static let identifier = "DynamicBannerCell"

    private var aspectConstraint: NSLayoutConstraint?
    var onImageDownload: (() -> Void)?

    let bannerImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = Theme.UI.cornerRadius
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.addSubview(bannerImageView)

        NSLayoutConstraint.activate([
            bannerImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            bannerImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Theme.UI.standardPadding * 2),
            bannerImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Theme.UI.standardPadding * 2),
            bannerImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }

    func config(image: URL?) {
        bannerImageView.kf.setImage(with: image) { [weak self] result in
            guard let self = self, case .success(let value) = result else {
                return
            }

            let imageSize = value.image.size
            let aspectRatio = imageSize.height / imageSize.width

            if let oldConstraint = self.aspectConstraint {
                oldConstraint.isActive = false
            }
            self.aspectConstraint = self.bannerImageView.heightAnchor
                .constraint(
                    equalTo: self.bannerImageView.widthAnchor,
                    multiplier: aspectRatio
                )
            self.aspectConstraint?.priority = .init(999)
            self.aspectConstraint?.isActive = true

            self.onImageDownload?()
        }
    }

    override func preferredLayoutAttributesFitting(
        _ layoutAttributes: UICollectionViewLayoutAttributes
    ) -> UICollectionViewLayoutAttributes {
        let targetSize = CGSize(width: layoutAttributes.frame.width, height: 0)
        let size = contentView.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        let attributes = super.preferredLayoutAttributesFitting(
            layoutAttributes
        )
        attributes.frame.size.height = ceil(size.height)
        return attributes
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        aspectConstraint?.isActive = false
        aspectConstraint = nil
    }
}
