//
//  SearchHistory.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/25/1404 AP.
//

import Foundation
import SwiftData

@Model
class SearchHistory {
    @Attribute(.unique) var text: String
    var timestamp: Date

    init(text: String, timestamp: Date = .now) {
        // Trimming whitespace ensures "Shoes " and "Shoes" are the same
        self.text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        self.timestamp = timestamp
    }
}
