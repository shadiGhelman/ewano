//
//  StoreView.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/25/1404 AP.
//

import SwiftUI

struct StoreView: View {
    let viewModel: ViewModel
    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: viewModel.icon)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure, .empty:
                        Color.boldGrey.opacity(0.1)
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(width: Theme.UI.iconSizeLarge, height: Theme.UI.iconSizeLarge)
                .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(viewModel.title)
                    .font(AppFont.body.fontSwiftUI)
                    .foregroundColor(.primary)
                
                Spacer()
            }
            FlowLayout {
                ForEach(viewModel.badges) { item in
                    BadgeView(viewModel: item, style: .tag)
                        .padding(2)
                }
            }
        }
    }

    struct ViewModel: Identifiable {
        let id: String
        let icon: String
        let title: String
        let badges: [BadgeView.ViewModel]
    }

}

#Preview {
    StoreView(viewModel: .dummy())
}

extension StoreView.ViewModel {
    static func dummy() -> Self {
        .init(
            id: UUID().uuidString,
            icon: "example",
            title: "title",
            badges: [
                .dummy(), .dummy(), .dummy(), .dummy(), .dummy(), .dummy(),
                .dummy(), .dummy(),
            ]
        )
    }
}
