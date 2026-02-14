//
//  HomeViewController+CollectionViewExtension.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/28/1404 AP.
//

import UIKit

extension HomeViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        switch viewModel.dataSource[section] {
        case .category(_, let items):
            return items.count
        case .banner(let items):
            return items.count
        case .shopGrid(let shops):
            return shops.count
        case .fixedBanner:
            return 1
        case .faq(let items):
            return items.count
        }
    }
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return viewModel.dataSource.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        switch viewModel.dataSource[indexPath.section] {

        case .category(_, let items):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: CategoryCollectionViewCell.identifier,
                    for: indexPath
                ) as? CategoryCollectionViewCell
            else { return UICollectionViewCell() }
            let currentItem = items[indexPath.row]
            cell.configure(image: currentItem.icon, title: currentItem.title)
            return cell

        case .banner(let items):
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: BannerImageCollectionViewCell.identifier,
                for: indexPath
            ) as? BannerImageCollectionViewCell else { return UICollectionViewCell() }

            cell.config(image: items[indexPath.row].imageURL)

            cell.onImageDownload = {
                DispatchQueue.main.async {
                    collectionView.performBatchUpdates(nil)
                    // collectionView.reconfigureItems(at: [indexPath])
                    //collectionViewLayout.invalidateLayout()
                }
            }
            return cell

        case .shopGrid(let shop):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: StoreCollectionViewCell.identifier,
                    for: indexPath
                ) as? StoreCollectionViewCell
            else { return UICollectionViewCell() }
            let currentItem = shop[indexPath.row]
            cell.configure(title: currentItem.title, image: currentItem.logo)
            return cell
        case .fixedBanner(let items):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: FixedBannerCollectionViewCell
                        .identifier,
                    for: indexPath
                ) as? FixedBannerCollectionViewCell
            else { return UICollectionViewCell() }

            cell.config(images: items.compactMap({ $0.imageURL }))

            return cell

        case .faq(let items):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: FaqCollectionViewCell.identifier,
                    for: indexPath
                ) as? FaqCollectionViewCell
            else { return UICollectionViewCell() }

            let currentItem = items[indexPath.row]

            cell.config(
                title: currentItem.question,
                description: currentItem.answer,
                showDescription: viewModel.expandedID == currentItem.id
            )

            return cell

        }
    }

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        switch viewModel.dataSource[indexPath.section] {
        case .faq(let items):
            viewModel.toggleFAQ(at: items[indexPath.row].id)
        default:
            break
        }
    }

    func collectionView(
        _ collectionView: UICollectionView,
        viewForSupplementaryElementOfKind kind: String,
        at indexPath: IndexPath
    ) -> UICollectionReusableView {
        guard kind == UICollectionView.elementKindSectionHeader else {
            return UICollectionReusableView()
        }

        guard
            let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: HeaderView.headerIdentifier,
                for: indexPath
            ) as? HeaderView
        else {
            return UICollectionReusableView()
        }

        switch viewModel.dataSource[indexPath.section] {
        case .category(let title, _):
            header.config(
                title: title,
                buttonText: NSLocalizedString("action_view_all", comment: "")
            )
        case .shopGrid:
            header.config(
                title: NSLocalizedString("section_online_shops", comment: ""),
                buttonText: NSLocalizedString("action_view_all", comment: "")
            )
        case .fixedBanner:
            header.config(
                title: NSLocalizedString("section_yalda", comment: ""),
                buttonText: ""
            )
        case .faq:
            header.config(
                title: NSLocalizedString("section_faq", comment: ""),
                buttonText: ""
            )
        default:
            header.config(title: "", buttonText: "")
        }

        return header

    }
}
