//
//  HomeViewController.swift
//  Shop
//
//  Created by Shadi Ghelman on 11/22/1404 AP.
//

import Combine
import SwiftData
import SwiftUI
import UIKit

class HomeViewController: UIViewController {
    private lazy var collectionView: UICollectionView = {
        let layout = HomeLayoutFactory.createLayout { [weak self] index in
            guard let self = self, index < self.viewModel.dataSource.count else { return nil }
            return self.viewModel.dataSource[index]
        }
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.delegate = self
        cv.dataSource = self
        return cv
    }()

    private var searchTextField: UISearchTextField = {
        let textField = UISearchTextField()
        textField.placeholder = NSLocalizedString("search_placeholder", comment: "")
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let profileImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.image = .init(named: "logo")
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .systemGray
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()

    private lazy var searchButton: UIButton = {
        let button = UIButton()
        button.setTitle("", for: [])
        button.backgroundColor = .clear
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(onSearchDidTouch), for: .touchUpInside)
        return button
    }()

    let viewModel = HomeViewModel(networkService: NetworkService())
    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBarItems()
        setupUI()
        registerCells()
        viewModel.viewDidLoad()
        bindViewModel()
    }

    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(collectionView)
        view.addSubview(searchTextField)
        view.addSubview(searchButton)
        view.addSubview(activityIndicator)

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            searchTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Theme.UI.standardPadding),
            searchTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Theme.UI.standardPadding),
            searchTextField.heightAnchor.constraint(equalToConstant: Theme.UI.searchBarHeight),

            searchButton.topAnchor.constraint(equalTo: searchTextField.topAnchor),
            searchButton.leadingAnchor.constraint(equalTo: searchTextField.leadingAnchor),
            searchButton.trailingAnchor.constraint(equalTo: searchTextField.trailingAnchor),
            searchButton.bottomAnchor.constraint(equalTo: searchTextField.bottomAnchor),

            collectionView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }

    private func registerCells() {
        collectionView.register(CategoryCollectionViewCell.self, forCellWithReuseIdentifier: CategoryCollectionViewCell.identifier)
        collectionView.register(BannerImageCollectionViewCell.self, forCellWithReuseIdentifier: BannerImageCollectionViewCell.identifier)
        collectionView.register(StoreCollectionViewCell.self, forCellWithReuseIdentifier: StoreCollectionViewCell.identifier)
        collectionView.register(FixedBannerCollectionViewCell.self, forCellWithReuseIdentifier: FixedBannerCollectionViewCell.identifier)
        collectionView.register(FaqCollectionViewCell.self, forCellWithReuseIdentifier: FaqCollectionViewCell.identifier)
        collectionView.register(HeaderView.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: HeaderView.headerIdentifier)
    }

    private func setupNavigationBarItems() {
        let containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.heightAnchor.constraint(equalToConstant: 36).isActive = true
        containerView.addSubview(profileImageView)

        NSLayoutConstraint.activate([
            profileImageView.topAnchor.constraint(equalTo: containerView.topAnchor),
            profileImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            profileImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            profileImageView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
        ])

        let barButtonItem = UIBarButtonItem(customView: containerView)
        barButtonItem.hidesSharedBackground = true
        
        if view.semanticContentAttribute == .forceLeftToRight {
            navigationItem.rightBarButtonItem = barButtonItem
        } else {
            navigationItem.leftBarButtonItem = barButtonItem
        }
    }
    

    private func bindViewModel() {
        viewModel.$isLoading
            .receive(on: RunLoop.main)
            .sink { [weak self] loading in self?.updateLoadingState(loading) }
            .store(in: &cancellables)

        viewModel.$dataSource
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in self?.collectionView.reloadData() }
            .store(in: &cancellables)

        viewModel.$expandedID
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in self?.reloadFAQSection() }
            .store(in: &cancellables)
    }

    private func updateLoadingState(_ loading: Bool) {
        if loading {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
        UIView.animate(withDuration: Theme.UI.animationDuration) {
            self.collectionView.alpha = loading ? 0 : 1
        }
    }

    private func reloadFAQSection() {
        guard let faqSectionIndex = viewModel.dataSource.firstIndex(where: { item in
            if case .faq = item { return true }
            return false
        }) else { return }
        
        UIView.animate(withDuration: Theme.UI.animationDuration) {
            self.collectionView.reloadSections([faqSectionIndex])
        }
    }

    @objc func onSearchDidTouch() {
        let searchViewModel = SearchViewModel(
            shops: viewModel.shopList,
            modelContext: DatabaseManager.shared.context
        )
        let searchViewController = SearchViewController(viewModel: searchViewModel)
        navigationController?.pushViewController(searchViewController, animated: true)
    }
}


#Preview {
    HomeViewController()
}
