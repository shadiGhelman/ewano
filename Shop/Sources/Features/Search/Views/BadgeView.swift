//
//  HistoryView.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/24/1404 AP.
//

import SwiftUI

struct BadgeView: View {
    let style: BadgeStyle
    let viewModel: ViewModel

    init(viewModel: ViewModel, style: BadgeStyle = .history) {
        self.viewModel = viewModel
        self.style = style
    }
    var body: some View {
        HStack {
            if let icon = viewModel.icon {
                Image(icon)
            }
            Text(viewModel.title)
                .font(style.font)
                .foregroundStyle(style.textColor)
        }
        .padding()
        .frame(height: style.height)

        .background(
            Capsule()
                .fill(style.backgroundColor)
        )
        .overlay(
            Capsule()
                .stroke(
                    style.borderColor,
                    lineWidth: style.borderColor == .clear ? 0 : 1
                )
        )
    }
    
    struct ViewModel: Identifiable {
        let id: String
        let title: String
        let icon: String?
    }
    
    struct BadgeStyle {
        var font: Font = AppFont.body.fontSwiftUI
        var height: CGFloat = 36
        var backgroundColor: Color = .white
        var borderColor: Color = .border
        var textColor: Color = .darkGrayShop

        static let history = BadgeStyle()
        static let tag = BadgeStyle(
            font: AppFont.subtitle.fontSwiftUI,
            height: 20,
            backgroundColor: .inactive,
            borderColor: .clear,
            textColor: .darkGrayShop
        )

    }
}

#Preview {
    BadgeView(viewModel: .dummy())
}

extension BadgeView.ViewModel {
    static func dummy() -> Self {
        return .init(id: UUID().uuidString, title: "title", icon: nil)
    }
}
