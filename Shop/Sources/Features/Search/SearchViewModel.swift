//
//  SearchViewModel.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Combine
import Foundation
import SwiftData

@MainActor
class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var filteredShops: [ShopItem] = []
    @Published var historyItems: [SearchHistory] = []

    private var modelContext: ModelContext?
    private var allShops: [ShopItem] = []
    private var cancellables = Set<AnyCancellable>()

    init(shops: [ShopItem], modelContext: ModelContext? = nil) {
        self.allShops = shops
        self.modelContext = modelContext

        // Initial fetch of history
        fetchHistory()

        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.performSearch(query: text)
            }
            .store(in: &cancellables)
    }

    // Call this from the View's .onAppear if context isn't available at init
    func setupContext(_ context: ModelContext) {
        self.modelContext = context
        fetchHistory()
    }

    func onEndSearch() {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        saveToHistory(query: searchText)
    }
    
    func onBadge(text: String) {
        searchText = text
    }
    private func fetchHistory() {
        guard let context = modelContext else { return }

        let descriptor = FetchDescriptor<SearchHistory>(
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )

        do {
            self.historyItems = try context.fetch(descriptor)

        } catch {
            // Handle error
        }

    }

    private func performSearch(query: String) {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard cleanQuery.count >= 3 else {
            filteredShops = []
            return
        }

        let results = allShops.filter { shop in
            shop.title.trimmingCharacters(in: .whitespacesAndNewlines)
                .localizedCaseInsensitiveContains(cleanQuery)
                || shop.tags.contains {
                    $0.title.trimmingCharacters(in: .whitespacesAndNewlines)
                        .localizedCaseInsensitiveContains(cleanQuery)
                }
        }

        self.filteredShops = results

    }
    
    private func saveToHistory(query: String) {
        guard let context = modelContext else { return }

        let newItem = SearchHistory(text: query)
        context.insert(newItem)

        // Important: Save and then refresh our local array
        try? context.save()
        fetchHistory()
    }

    func clearAllHistory() {
        guard let context = modelContext else { return }

        do {

            try context.delete(model: SearchHistory.self)
            try context.save()

            self.historyItems = []
        } catch {
            // Handle error
        }
    }

    func deleteHistoryItem(_ item: SearchHistory) {
        guard let context = modelContext else { return }
        
        context.delete(item)
        
        do {
            try context.save()
            fetchHistory()
        } catch {
            print("Failed to delete history item: \(error)")
        }
    }
}
