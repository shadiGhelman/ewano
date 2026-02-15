//
//  SearchView.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/24/1404 AP.
//

import SwiftData
import SwiftUI

struct SearchView: View {
    @FocusState var isFocused: Bool
    @StateObject var viewModel: SearchViewModel
    var body: some View {
        VStack(spacing: Theme.UI.standardPadding) {
            CustomSearchBar(text: $viewModel.searchText)
                .focused($isFocused, equals: true)
                .padding(.horizontal, Theme.UI.standardPadding)
            ScrollView {
                LazyVStack {
                    if viewModel.filteredShops.isEmpty,
                        !viewModel.historyItems.isEmpty
                    {
                        VStack(
                            alignment: .leading,
                            spacing: Theme.UI.standardPadding
                        ) {
                            HStack {
                                Text("recent_searches")
                                    .font(AppFont.caption.fontSwiftUI)
                                    .foregroundColor(.secondary)
                                Spacer()
                                Button {
                                    viewModel.clearAllHistory()
                                } label: {
                                    Image(.delet)
                                        .resizable()
                                        .frame(
                                            width: Theme.UI.iconSizeSmall,
                                            height: Theme.UI.iconSizeSmall
                                        )
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.horizontal, 4)

                            FlowLayout {
                                ForEach(viewModel.historyItems, id: \.text) {
                                    item in

                                    BadgeView(
                                        viewModel: .init(
                                            id: item.text,
                                            title: item.text,
                                            icon: "searchHistory"
                                        )
                                    )
                                    .padding(2)
                                    .onTapGesture {
                                        viewModel.onBadge(text: item.text)
                                    }
                                    .contextMenu {
                                        Button("delete", systemImage: "trash", role: .destructive) {
                                            viewModel.deleteHistoryItem(item)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.vertical, 4)
                        .listRowSeparator(.hidden)
                    }

                    ForEach(viewModel.filteredShops, id: \.id) { item in
                        StoreView(
                            viewModel: .init(
                                id: item.id,
                                icon: item.logo,
                                title: item.title,
                                badges: item.tags.map { tag in
                                    BadgeView.ViewModel(
                                        id: tag.id,
                                        title: tag.title,
                                        icon: nil
                                    )
                                }
                            )
                        )
                        .padding(.vertical, 4)
                    }
                }

            }
        }
        .onChange(of: isFocused, { oldValue, newValue in
            if newValue == false {
                viewModel.onEndSearch()
            }
        })
        .padding(.top, Theme.UI.standardPadding)
        .padding(.horizontal, Theme.UI.standardPadding)
        .environment(\.layoutDirection, .rightToLeft)
        .scrollDismissesKeyboard(.immediately)
    }
}

#Preview {
    SearchView(viewModel: SearchViewModel(shops: []))
}
