//
//  MainUIBuilder.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit

struct MainUIElements {
    let scrollView: UIScrollView
    let contentView: UIView
    let promotedBannerView: UIView
    let promotedBackgroundImageView: UIImageView
    let gradientLayer: CAGradientLayer
    let watchButton: UIButton
    let favoritesSectionLabel: UILabel
    let favoritesCollectionView: UICollectionView
    let gallerySectionLabel: UILabel
    let galleryTableView: UITableView
    let loadingIndicator: UIActivityIndicatorView
}

final class MainUIBuilder {
    func buildUIElements() -> MainUIElements {
        return MainUIElements(
            scrollView: createScrollView(),
            contentView: createContentView(),
            promotedBannerView: createPromotedBannerView(),
            promotedBackgroundImageView: createPromotedBackgroundImageView(),
            gradientLayer: createGradientLayer(),
            watchButton: createWatchButton(),
            favoritesSectionLabel: createFavoritesSectionLabel(),
            favoritesCollectionView: createFavoritesCollectionView(),
            gallerySectionLabel: createGallerySectionLabel(),
            galleryTableView: createGalleryTableView(),
            loadingIndicator: createLoadingIndicator()
        )
    }

    private func createScrollView() -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        return scrollView
    }

    private func createContentView() -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }

    private func createPromotedBannerView() -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .mainBackground
        return view
    }

    private func createPromotedBackgroundImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .mainGray
        return imageView
    }

    private func createGradientLayer() -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor.clear.cgColor,
            UIColor.mainBackground.withAlphaComponent(0.7).cgColor,
            UIColor.mainBackground.cgColor
        ]
        gradient.locations = [0.5, 0.7, 1.0]
        return gradient
    }

    private func createWatchButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .mainOrange
        button.setTitle("Смотреть", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.layer.cornerRadius = 4
        button.layer.masksToBounds = true
        return button
    }

    private func createFavoritesSectionLabel() -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textColor = .mainOrange
        label.text = "Избранное"
        label.isHidden = true
        return label
    }

    private func createFavoritesCollectionView() -> UICollectionView {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 120, height: 172)
        layout.minimumLineSpacing = 16

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(FavoriteMovieCell.self, forCellWithReuseIdentifier: "FavoriteMovieCell")
        collectionView.isHidden = true
        return collectionView
    }

    private func createGallerySectionLabel() -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textColor = .mainOrange
        label.text = "Галерея"
        return label
    }

    private func createGalleryTableView() -> UITableView {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.register(GalleryMovieCell.self, forCellReuseIdentifier: "GalleryMovieCell")
        tableView.isScrollEnabled = false
        return tableView
    }

    private func createLoadingIndicator() -> UIActivityIndicatorView {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .mainOrange
        indicator.hidesWhenStopped = true
        return indicator
    }
}
