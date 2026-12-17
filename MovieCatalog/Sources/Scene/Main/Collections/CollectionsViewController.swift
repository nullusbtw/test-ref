//
//  CollectionsViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.10.2025.
//

import UIKit

final class CollectionsViewController: UIViewController {

    private var collections: [MovieCollection] = []
    private let collectionsManager = CollectionsManager.shared

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        loadCollections()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadCollections()
    }

    private func setup() {
        view.backgroundColor = .mainBackground
        setupUI()
        setupConstraints()
    }

    private func loadCollections() {
        collections = collectionsManager.getCollections()
        tableView.reloadData()
    }

    @objc private func addButtonTapped() {
        let createVC = CreateCollectionViewController()
        createVC.delegate = self
        navigationController?.pushViewController(createVC, animated: true)
    }

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Коллекции"
        label.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        label.textColor = .white
        return label
    }()

    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.register(CollectionTableViewCell.self, forCellReuseIdentifier: "CollectionCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        return tableView
    }()

    private lazy var addButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let largeConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium, scale: .medium)
        let plusImage = UIImage(systemName: "plus", withConfiguration: largeConfig)
        button.setImage(plusImage, for: .normal)
        button.tintColor = .white
        button.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
        return button
    }()

    private func setupUI() {
        view.addSubview(titleLabel)
        view.addSubview(tableView)
        view.addSubview(addButton)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 0),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            addButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -17),
            addButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            addButton.widthAnchor.constraint(equalToConstant: 50),
            addButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}

extension CollectionsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return collections.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "CollectionCell", for: indexPath) as? CollectionTableViewCell else {
            fatalError("Unable to dequeue CollectionTableViewCell")
        }
        let collection = collections[indexPath.row]
        cell.configure(with: collection)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let collection = collections[indexPath.row]
        let detailsVC = CollectionDetailsViewController(collection: collection)
        navigationController?.pushViewController(detailsVC, animated: true)
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }

    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return !collections[indexPath.row].isDefault
    }

    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let collection = collections[indexPath.row]
            collectionsManager.deleteCollection(collection.id)
            loadCollections()
        }
    }
}

extension CollectionsViewController: CreateCollectionViewControllerDelegate {
    func didCreateCollection() {
        loadCollections()
    }
}
