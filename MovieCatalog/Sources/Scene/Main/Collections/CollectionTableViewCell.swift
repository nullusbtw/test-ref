//
//  CollectionTableViewCell.swift
//  MovieCatalog
//
//  Created by валентин горин on 29.10.2025.
//

import UIKit

final class CollectionTableViewCell: UITableViewCell {

    func configure(with collection: MovieCollection) {
        contentView.subviews.forEach { $0.removeFromSuperview() }
        backgroundColor = .clear
        selectionStyle = .none

        let isFavorite = collection.name == "Избранное"

        let iconSize: CGFloat = isFavorite ? 65 : 50
        let iconImageSize: CGFloat = isFavorite ? 35 : 25
        let cornerRadius: CGFloat = isFavorite ? 33 : 25
        let spacingImage: CGFloat = isFavorite ? 12 : 20
        let spacingText: CGFloat = isFavorite ? 24 : 32

        let containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = .mainBackground
        containerView.layer.cornerRadius = 12

        let iconView = UIView()
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.backgroundColor = .mainOrange
        iconView.layer.cornerRadius = cornerRadius

        let iconImageView = UIImageView()
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.image = UIImage(systemName: collection.iconName)
        iconImageView.tintColor = .white
        iconImageView.contentMode = .scaleAspectFit

        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = collection.name
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = .white

        let arrowImageView = UIImageView()
        arrowImageView.translatesAutoresizingMaskIntoConstraints = false
        arrowImageView.image = UIImage(systemName: "chevron.right")
        arrowImageView.tintColor = .mainGray
        arrowImageView.contentMode = .scaleAspectFit

        contentView.addSubview(containerView)
        containerView.addSubview(iconView)
        iconView.addSubview(iconImageView)
        containerView.addSubview(titleLabel)
        containerView.addSubview(arrowImageView)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),

            iconView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: spacingImage),
            iconView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: iconSize),
            iconView.heightAnchor.constraint(equalToConstant: iconSize),

            iconImageView.centerXAnchor.constraint(equalTo: iconView.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconView.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: iconImageSize),
            iconImageView.heightAnchor.constraint(equalToConstant: iconImageSize),

            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: spacingText),
            titleLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),

            arrowImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            arrowImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            arrowImageView.widthAnchor.constraint(equalToConstant: 16),
            arrowImageView.heightAnchor.constraint(equalToConstant: 16)
        ])
    }
}
