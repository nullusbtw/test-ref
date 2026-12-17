//
//  CollectionDetailsViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 29.10.2025.
//

import UIKit

final class CollectionDetailsViewController: UIViewController {

    private let collection: MovieCollection

    init(collection: MovieCollection) {
        self.collection = collection
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    private func setup() {
        view.backgroundColor = .mainBackground
        title = collection.name

        // Временная заглушка: список фильмов коллекции ещё не реализован
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Детали коллекции: \(collection.name)"
        label.textColor = .white
        label.textAlignment = .center

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        if !collection.isDefault {
            setupEditButton()
        }
    }

    private func setupEditButton() {
        let largeConfig = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium, scale: .large)
        let pencilImage = UIImage(systemName: "pencil", withConfiguration: largeConfig)
        let editButton = UIBarButtonItem(
            image: pencilImage,
            style: .plain,
            target: self,
            action: #selector(editButtonTapped)
        )
        editButton.tintColor = .white
        navigationItem.rightBarButtonItem = editButton
    }

    @objc private func editButtonTapped() {
        let changeVC = ChangeCollectionViewController(collection: collection)
        navigationController?.pushViewController(changeVC, animated: true)
    }
}
