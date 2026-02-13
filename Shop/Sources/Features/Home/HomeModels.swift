//
//  HomeModels.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Foundation

// MARK: - API DTOs
struct RootDTO: Decodable {
    let home: HomeDTO
    let categories: [CategoryDTO]
    let shops: [ShopDTO]
    let banners: [BannerDTO]
    let tags: [CategoryDTO]
}

struct HomeDTO: Decodable {
    let sections: [SectionDTO]
    let faq: FAQRootDTO
}

struct FAQRootDTO: Decodable {
    let id, title: String
    let sections: [AboutRootDTO]
}

struct AboutRootDTO: Decodable {
    let title, description: String
}

struct SectionDTO: Decodable {
    let type: HomeSectionType
    let title: String?
    let list: [String]
}

enum HomeSectionType: String, Decodable {
    case category = "CATEGORY"
    case banner = "BANNER"
    case shop = "SHOP"
    case fixedBanner = "FIXEDBANNER"
    case unknown

    // Safety: If API sends a new type, we map to .unknown instead of crashing
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let value = try container.decode(String.self)
        self = HomeSectionType(rawValue: value) ?? .unknown
    }
}

// MARK: - Domain/UI Models
enum HomeSection {
    case category(title: String, items: [CategoryItem])
    case banner(items: [BannerItem])
    case shopGrid(shops: [ShopItem])
    case fixedBanner(items: [BannerItem])
    case faq(items: [FAQItem])
}

// Individual Items
struct CategoryItem {
    let id: String
    let title: String
    let icon: String
}
struct BannerItem {
    let id: String
    let imageURL: URL?
}
struct ShopItem {
    let id: String
    let title: String
    let logo: String
    let tags: [CategoryItem]
}
struct FAQItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
}

// Individual Items

struct CategoryDTO: Decodable {
    let id: String
    let title: String
    let iconUrl: String
}
struct ShopDTO: Decodable {
    let id: String
    let title: String
    let iconUrl: String
    let tags: [String]?
}
struct BannerDTO: Decodable {
    let id: String
    let imageUrl: String
}
