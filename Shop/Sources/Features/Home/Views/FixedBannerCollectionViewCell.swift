//
//  FixedBannerCollectionViewCell.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/23/1404 AP.
//

import Kingfisher
import UIKit

//TODO: collectionview rtl scroll
class FixedBannerCollectionViewCell: UICollectionViewCell {

    static let identifier = "FixedBannerCell"

    let mainStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    let leadingStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    let trailingStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    var topLeadingImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    var topTrailingImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    var bottomLeadingImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    var bottomTrailingImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
  

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    func setupUI() {
        contentView.addSubview(mainStack)
        NSLayoutConstraint.activate(
            [
                mainStack.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                    constant: 16
                ),
                mainStack.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor,
                    constant: -16
                ),
                mainStack.topAnchor.constraint(
                    equalTo: contentView.topAnchor,
                    constant: 16
                ),
                mainStack.bottomAnchor.constraint(
                    equalTo: contentView.bottomAnchor,
                    constant: -16
                ),
                mainStack.heightAnchor.constraint(
                    equalTo: mainStack.widthAnchor,
                    multiplier: 1
                ),
            ])

        mainStack.addArrangedSubview(leadingStack)
        mainStack.addArrangedSubview(trailingStack)
        leadingStack.addArrangedSubview(topLeadingImageView)
        leadingStack.addArrangedSubview(bottomLeadingImageView)
        trailingStack.addArrangedSubview(topTrailingImageView)
        trailingStack.addArrangedSubview(bottomTrailingImageView)

    }

    func config(images: [URL]) {
       

        images.reversed().enumerated().forEach { index, item in
            switch index {
            case 0:
                topLeadingImageView.kf.setImage(with: item)
                trailingStack.isHidden = true
                bottomLeadingImageView.isHidden = true
                topTrailingImageView.isHidden = true
                bottomTrailingImageView.isHidden = true
                
            case 1:
              
                bottomLeadingImageView.kf.setImage(with: item)
                trailingStack.isHidden = true
                bottomLeadingImageView.isHidden = false
                topTrailingImageView.isHidden = true
                bottomTrailingImageView.isHidden = true
            case 2:
                topTrailingImageView.kf.setImage(with: item)
                trailingStack.isHidden = false
                topTrailingImageView.isHidden = false
                bottomTrailingImageView.isHidden = true
            case 3:
               
                bottomLeadingImageView.kf.setImage(with: item)
                bottomTrailingImageView.isHidden = false
            default:
                break
            }
        }
    }
}
