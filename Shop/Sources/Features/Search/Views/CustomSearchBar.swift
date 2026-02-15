//
//  CustomSearchBar.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/26/1404 AP.
//

import SwiftUI

struct CustomSearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.persianGreen)

            TextField("search_placeholder", text: $text)
                .font(AppFont.body.fontSwiftUI)

            if !text.isEmpty {
                Button(action: {
                    self.text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                        .padding(4)
                }
                .transition(.opacity)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: Theme.UI.cornerRadius)
                .fill(Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.UI.cornerRadius)
                .stroke(Color.persianGreen, lineWidth: 1)
        )
    }
}
