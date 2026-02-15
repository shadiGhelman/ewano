import SwiftUI
import UIKit

class SearchViewController: UIViewController {

    private let viewModel: SearchViewModel

    // MARK: - Initializers

    init(viewModel: SearchViewModel) {
        self.viewModel = viewModel
        // You must call the designated initializer for UIViewController
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        // This is required if the view controller is ever loaded from a Storyboard or XIB
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupSwiftUIView()

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationItem.hidesBackButton = true
    }

    // MARK: - Setup

    private func setupSwiftUIView() {

        let searchView = SearchView(viewModel: self.viewModel)

        let hostingController = UIHostingController(rootView: searchView)
        let backButton = UIButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.backward"), for: .normal)
        backButton.addTarget(
            self,
            action: #selector(navigateBack),
            for: .touchUpInside
        )
        let barButtonItem = UIBarButtonItem(customView: backButton)
        barButtonItem.hidesSharedBackground = true
        navigationItem.leftBarButtonItem = barButtonItem
  
        addChild(hostingController)
        view.addSubview(hostingController.view)

        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            hostingController.view.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),
            hostingController.view.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            hostingController.view.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
        ])

        hostingController.didMove(toParent: self)
    }
    @objc func navigateBack() {
        navigationController?.popViewController(animated: true)
    }

}
