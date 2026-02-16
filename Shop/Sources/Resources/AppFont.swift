//
//  AppFont.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import SwiftUI
import UIKit

enum AppFont {
    case header
    case body
    case caption
    case subtitle
    case paragraph

    private var fontFamily: String {
        return "IRANYekan"
    }

    var font: UIFont {
        switch self {
        case .header:
            return UIFont(name: "\(fontFamily)-Bold", size: 24) ?? .systemFont(ofSize: 24, weight: .bold)
        case .body:
            return UIFont(name: fontFamily, size: 16) ?? .systemFont(ofSize: 16, weight: .regular)
        case .caption:
            return UIFont(name: "\(fontFamily)-Medium", size: 14) ?? .systemFont(ofSize: 14, weight: .medium)
        case .subtitle:
            return UIFont(name: "\(fontFamily)-Light", size: 12) ?? .systemFont(ofSize: 12, weight: .light)
        case .paragraph:
            return UIFont(name: "\(fontFamily)-Light", size: 12) ?? .systemFont(ofSize: 12, weight: .light)
        }
    }

    var fontSwiftUI: Font {
        switch self {
        case .header:
            return .custom("\(fontFamily)-Bold", size: 24)
        case .body:
            return .custom(fontFamily, size: 16)
        case .caption:
            return .custom("\(fontFamily)-Medium", size: 14)
        case .subtitle:
            return .custom("\(fontFamily)-Light", size: 12)
        case .paragraph:
            return .custom("\(fontFamily)-Light", size: 12)
        }
    }

    static func custom(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        let suffix: String
        switch weight {
        case .thin: suffix = "-Thin"
        case .light: suffix = "-Light"
        case .medium: suffix = "-Medium"
        case .bold: suffix = "-Bold"
        case .heavy, .black: suffix = "-Black"
        default: suffix = ""
        }
        return UIFont(name: "IRANYekan\(suffix)", size: size) ?? .systemFont(ofSize: size, weight: weight)
    }
}
