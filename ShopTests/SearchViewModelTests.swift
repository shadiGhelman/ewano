//
//  SearchViewModelTests.swift
//  ShopTests
//
//  Created by Shadi Ghelman on 11/26/1404 AP.
//

import Testing
import Foundation
@testable import Shop

@MainActor
struct SearchViewModelTests {
    
    @Test("Searching by title returns matching shops")
    func searchByTitle() async {
        // Given
        let mockShops = [
            ShopItem(id: UUID().uuidString, title: "Apple Store", logo: "", tags: [.init(id: UUID().uuidString, title: "Tech", icon: "")]),
            ShopItem(id: UUID().uuidString, title: "Nike", logo: "", tags: [.init(id: UUID().uuidString, title: "Shoes", icon: "")])
        ]
        let viewModel = SearchViewModel.init(shops: mockShops)
        
        // When
        viewModel.onBadge(text: "Apple")
        try? await Task.sleep(for: .milliseconds(400))
       
        
        // Then
        #expect(viewModel.filteredShops.count == 1)
        #expect(viewModel.filteredShops.first?.title == "Apple Store")
    }

    @Test("Searching by tags returns matching shops")
    func searchByTags() async {
        // Given
        let mockShops = [
            ShopItem(id: UUID().uuidString, title: "Nike", logo: "", tags: [.init(id: UUID().uuidString, title: "Shoes", icon: ""), .init(id: UUID().uuidString, title: "Sport", icon: "")])
        ]
        let viewModel = SearchViewModel(shops: mockShops)
        
        // When
        viewModel.onBadge(text: "Sport")
        
        try? await Task.sleep(for: .milliseconds(400))
        
        // Then
        #expect(viewModel.filteredShops.contains(where: { $0.tags.contains(where: {$0.title == "Sport"}) }))
    }
}
