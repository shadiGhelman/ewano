//
//  HomeViewModel.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/25/1404 AP.
//

import Combine
import Foundation

@MainActor
class HomeViewModel: ObservableObject {
    @Published var dataSource: [HomeSection] = []
    @Published var isLoading = false
    @Published var expandedID: UUID? = nil

    var shopList: [ShopItem] = []

    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    func viewDidLoad() {
        Task {
            await fetchHomeData()
        }
    }
    func fetchHomeData() async {
        isLoading = true
        defer { isLoading = false }

        do {

            let root: RootDTO = try await networkService.request(endpoint: .shopHome)

            shopList = root.shops.map({ item in
                return .init(
                    id: item.id,
                    title: item.title,
                    logo: item.iconUrl,
                    tags: item.tags?.compactMap({ id in
                        root.tags.first(where: { $0.id == id })
                    }).map({
                        CategoryItem(id: $0.id, title: $0.title, icon: $0.id)
                    }) ?? []
                )
            })

            let sections = HomeDataProcessor.map(root: root)

            self.dataSource = sections
        } catch {
            print("Request Failed: \(error)")
        }
    }

    func toggleFAQ(at id: UUID) {

        if expandedID == id {
            expandedID = nil
        } else {
            expandedID = id
        }

    }
}
