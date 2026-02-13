//
//  HomeMapper.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Foundation

class HomeDataProcessor {
    static func map(root: RootDTO) -> [HomeSection] {
        return root.home.sections.compactMap { sectionDTO in
            switch sectionDTO.type {
            case .category:
                let items = sectionDTO.list.compactMap { id in
                    root.categories.first(where: { $0.id == id })
                }.map {
                    CategoryItem(id: $0.id, title: $0.title, icon: $0.iconUrl)
                }
                return .category(title: sectionDTO.title ?? "", items: items)

            case .banner:
                let items = sectionDTO.list.compactMap { id in
                    root.banners.first(where: { $0.id == id })
                }.map {
                    BannerItem(id: $0.id, imageURL: URL(string: $0.imageUrl))
                }
                return .banner(items: items)

            case .shop:
                let items = sectionDTO.list.compactMap { id in
                    root.shops.first(where: { $0.id == id })
                }.map {
                    ShopItem(
                        id: $0.id,
                        title: $0.title,
                        logo: $0.iconUrl,
                        tags: $0.tags?.compactMap({ id in
                            root.tags.first(where: { $0.id == id })
                        }).map({
                            CategoryItem(
                                id: $0.id,
                                title: $0.title,
                                icon: $0.id
                            )
                        }) ?? []
                    )
                }
                return .shopGrid(shops: items)

            case .fixedBanner:
                let items = sectionDTO.list.compactMap { id in
                    root.banners.first(where: { $0.id == id })
                }.map {
                    BannerItem(id: $0.id, imageURL: URL(string: $0.imageUrl))
                }
                return .fixedBanner(items: items)

            case .unknown:
                return nil
            }
        } + [createFAQSection(from: root.home.faq)]
    }

    private static func createFAQSection(from faqRoot: FAQRootDTO) -> HomeSection {
        let items = faqRoot.sections.map {
            FAQItem(question: $0.title, answer: $0.description)
        }
        return .faq(items: items)
    }
}
