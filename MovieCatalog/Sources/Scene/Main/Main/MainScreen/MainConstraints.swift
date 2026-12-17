//
//  MainConstraints.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit

final class MainConstraints {
    static func setupConstraints(for viewController: MainViewController) {
        guard let view = viewController.view else { return }

        viewController.galleryTableViewHeightConstraint = viewController.galleryTableView.heightAnchor.constraint(
            equalToConstant: 600)
        viewController.galleryTableViewHeightConstraint?.isActive = true

        viewController.gallerySectionTopConstraint = viewController.gallerySectionLabel.topAnchor.constraint(
            equalTo: viewController.promotedBannerView.bottomAnchor, constant: 24)
        viewController.gallerySectionTopConstraint?.isActive = true

        NSLayoutConstraint.activate([
            viewController.scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            viewController.scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            viewController.scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            viewController.scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            viewController.contentView.topAnchor.constraint(equalTo: viewController.scrollView.topAnchor),
            viewController.contentView.leadingAnchor.constraint(equalTo: viewController.scrollView.leadingAnchor),
            viewController.contentView.trailingAnchor.constraint(equalTo: viewController.scrollView.trailingAnchor),
            viewController.contentView.bottomAnchor.constraint(equalTo: viewController.scrollView.bottomAnchor),
            viewController.contentView.widthAnchor.constraint(equalTo: viewController.scrollView.widthAnchor),

            viewController.promotedBannerView.topAnchor.constraint(equalTo: viewController.contentView.topAnchor),
            viewController.promotedBannerView.leadingAnchor.constraint(
                equalTo: viewController.contentView.leadingAnchor),
            viewController.promotedBannerView.trailingAnchor.constraint(
                equalTo: viewController.contentView.trailingAnchor),
            viewController.promotedBannerView.heightAnchor.constraint(equalToConstant: 400),

            viewController.promotedBackgroundImageView.topAnchor.constraint(
                equalTo: viewController.promotedBannerView.topAnchor),
            viewController.promotedBackgroundImageView.leadingAnchor.constraint(
                equalTo: viewController.promotedBannerView.leadingAnchor),
            viewController.promotedBackgroundImageView.trailingAnchor.constraint(
                equalTo: viewController.promotedBannerView.trailingAnchor),
            viewController.promotedBackgroundImageView.bottomAnchor.constraint(
                equalTo: viewController.promotedBannerView.bottomAnchor),

            viewController.watchButton.centerXAnchor.constraint(
                equalTo: viewController.promotedBannerView.centerXAnchor),
            viewController.watchButton.bottomAnchor.constraint(
                equalTo: viewController.promotedBannerView.bottomAnchor, constant: -40),
            viewController.watchButton.widthAnchor.constraint(equalToConstant: 160),
            viewController.watchButton.heightAnchor.constraint(equalToConstant: 44),

            viewController.favoritesSectionLabel.topAnchor.constraint(
                equalTo: viewController.promotedBannerView.bottomAnchor, constant: 24),
            viewController.favoritesSectionLabel.leadingAnchor.constraint(
                equalTo: viewController.contentView.leadingAnchor, constant: 16),
            viewController.favoritesSectionLabel.trailingAnchor.constraint(
                equalTo: viewController.contentView.trailingAnchor, constant: -16),

            viewController.favoritesCollectionView.topAnchor.constraint(
                equalTo: viewController.favoritesSectionLabel.bottomAnchor, constant: 12),
            viewController.favoritesCollectionView.leadingAnchor.constraint(
                equalTo: viewController.contentView.leadingAnchor, constant: 16),
            viewController.favoritesCollectionView.trailingAnchor.constraint(
                equalTo: viewController.contentView.trailingAnchor),
            viewController.favoritesCollectionView.heightAnchor.constraint(equalToConstant: 172),

            viewController.gallerySectionLabel.leadingAnchor.constraint(
                equalTo: viewController.contentView.leadingAnchor, constant: 16),
            viewController.gallerySectionLabel.trailingAnchor.constraint(
                equalTo: viewController.contentView.trailingAnchor, constant: -16),

            viewController.galleryTableView.topAnchor.constraint(
                equalTo: viewController.gallerySectionLabel.bottomAnchor, constant: 12),
            viewController.galleryTableView.leadingAnchor.constraint(equalTo: viewController.contentView.leadingAnchor),
            viewController.galleryTableView.trailingAnchor.constraint(
                equalTo: viewController.contentView.trailingAnchor),
            viewController.galleryTableView.bottomAnchor.constraint(equalTo: viewController.contentView.bottomAnchor),

            viewController.loadingIndicator.centerXAnchor.constraint(equalTo: viewController.contentView.centerXAnchor),
            viewController.loadingIndicator.topAnchor.constraint(
                equalTo: viewController.galleryTableView.bottomAnchor, constant: 16)
        ])
    }
}
