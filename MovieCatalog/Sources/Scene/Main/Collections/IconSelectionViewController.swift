//
//  IconSelectionViewControllerDelegate.swift
//  MovieCatalog
//
//  Created by валентин горин on 29.10.2025.
//

import UIKit

protocol IconSelectionViewControllerDelegate: AnyObject {
    func didSelectIcon(iconName: String)
}

final class IconSelectionViewController: UIViewController {

    weak var delegate: IconSelectionViewControllerDelegate?

    private let icons = [
        "heart", "book", "checkmark.circle", "clock", "cloud.heavyrain", "cup.and.saucer",
        "safari", "dollarsign", "bolt", "basketball", "hearingdevice.ear", "medal",
        "dumbbell", "star", "gamecontroller", "flame", "flask", "bolt",
        "bolt.heart", "person", "person.slash", "graduationcap", "key", "lightbulb",
        "cross.case", "moon", "music.note", "eye.slash", "airplane", "space",
        "snowflake", "syringe", "sun.max", "pin", "mappin", "location"
    ]

    init () {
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
        setupNavigationBar()
        setupUI()
        setupConstraints()
    }

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let spacing: CGFloat = 16
        let totalSpacing = spacing * 3
        let availableWidth = UIScreen.main.bounds.width - totalSpacing - 32
        let itemSize = availableWidth / 4

        layout.itemSize = CGSize(width: itemSize, height: itemSize)
        layout.minimumInteritemSpacing = spacing
        layout.minimumLineSpacing = spacing
        layout.sectionInset = UIEdgeInsets(top: 20, left: 16, bottom: 20, right: 16)

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .mainBackground
        collectionView.register(IconCollectionViewCell.self, forCellWithReuseIdentifier: "IconCell")
        collectionView.dataSource = self
        collectionView.delegate = self
        return collectionView
    }()

    private func setupNavigationBar() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .grayIconSelectioncolor
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 17, weight: .bold)
        ]

        appearance.shadowColor = .grayIconSelectioncolor
        appearance.shadowImage = UIImage()

        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance

        navigationItem.title = "Выберите иконку"

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Отмена",
            style: .plain,
            target: self,
            action: #selector(cancelButtonTapped)
        )
        navigationItem.rightBarButtonItem?.tintColor = .mainOrange
    }

    @objc private func cancelButtonTapped() {
        dismiss(animated: true)
    }

    private func setupUI() {
        view.addSubview(collectionView)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

extension IconSelectionViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return icons.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "IconCell",
                                                            for: indexPath) as? IconCollectionViewCell else {
            fatalError("Unable to dequeue IconCollectionViewCell")
        }
        cell.configure(with: icons[indexPath.item])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedIcon = icons[indexPath.item]
        delegate?.didSelectIcon(iconName: selectedIcon)
        dismiss(animated: true)
    }
}

class IconCollectionViewCell: UICollectionViewCell {
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        backgroundColor = .mainOrange
        layer.cornerRadius = frame.width / 2

        contentView.addSubview(iconImageView)

        NSLayoutConstraint.activate([
            iconImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.5),
            iconImageView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.5)
        ])
    }

    func configure(with iconName: String) {
        iconImageView.image = UIImage(systemName: iconName)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = frame.width / 2
    }
}
