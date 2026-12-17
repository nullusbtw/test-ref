//
//  MainViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import UIKit
import Alamofire
import KeychainSwift

final class MainViewController: UIViewController {

    static let galleryRowHeight: CGFloat = 160

    var promotedMovie: Movie?
    var favoriteMovies: [Movie] = []
    var allMovies: [Movie] = []
    var currentPage = 1
    var isLoading = false
    var hasMorePages = true

    private let keyChain = KeychainSwift()
    private let networkService = MainNetworkService()
    private let uiBuilder = MainUIBuilder()

    var scrollView: UIScrollView!
    var contentView: UIView!
    var promotedBannerView: UIView!
    var promotedBackgroundImageView: UIImageView!
    var gradientLayer: CAGradientLayer!
    var watchButton: UIButton!
    var favoritesSectionLabel: UILabel!
    var favoritesCollectionView: UICollectionView!
    var gallerySectionLabel: UILabel!
    var galleryTableView: UITableView!
    var loadingIndicator: UIActivityIndicatorView!

    var galleryTableViewHeightConstraint: NSLayoutConstraint?
    var gallerySectionTopConstraint: NSLayoutConstraint?

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupConstraints()

        scrollView.contentInsetAdjustmentBehavior = .never
        navigationController?.setNavigationBarHidden(true, animated: false)

        loadFavorites()
        loadMovies()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadFavorites()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: false)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = promotedBannerView.bounds
    }

    private func setupUI() {
        view.backgroundColor = .mainBackground

        let uiElements = uiBuilder.buildUIElements()

        scrollView = uiElements.scrollView
        contentView = uiElements.contentView
        promotedBannerView = uiElements.promotedBannerView
        promotedBackgroundImageView = uiElements.promotedBackgroundImageView
        gradientLayer = uiElements.gradientLayer
        watchButton = uiElements.watchButton
        favoritesSectionLabel = uiElements.favoritesSectionLabel
        favoritesCollectionView = uiElements.favoritesCollectionView
        gallerySectionLabel = uiElements.gallerySectionLabel
        galleryTableView = uiElements.galleryTableView
        loadingIndicator = uiElements.loadingIndicator

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(promotedBannerView)
        promotedBannerView.addSubview(promotedBackgroundImageView)
        promotedBannerView.layer.addSublayer(gradientLayer)
        promotedBannerView.addSubview(watchButton)
        contentView.addSubview(favoritesSectionLabel)
        contentView.addSubview(favoritesCollectionView)
        contentView.addSubview(gallerySectionLabel)
        contentView.addSubview(galleryTableView)
        contentView.addSubview(loadingIndicator)

        setupDelegates()
        setupTargets()
    }

    private func setupDelegates() {
        favoritesCollectionView.delegate = self
        favoritesCollectionView.dataSource = self
        galleryTableView.delegate = self
        galleryTableView.dataSource = self
    }

    private func setupTargets() {
        watchButton.addTarget(self, action: #selector(watchButtonTapped), for: .touchUpInside)
    }

    private func setupConstraints() {
        MainConstraints.setupConstraints(for: self)
    }

    @objc private func watchButtonTapped() {
        guard let movie = promotedMovie else { return }
        let movieVC = MovieDetailViewController(movieId: movie.id)
        navigationController?.pushViewController(movieVC, animated: true)
    }
}

extension MainViewController {
    func loadFavorites() {
        networkService.loadFavorites { [weak self] result in
            self?.handleFavoritesResult(result)
        }
    }

    private func handleFavoritesResult(_ result: Result<[Movie], Error>) {
        switch result {
        case .success(let movies):
            self.favoriteMovies = movies
            self.updateFavoritesSection()
        case .failure(let error):
            if let afError = error as? AFError,
               let statusCode = afError.responseCode, statusCode == 401 {
                self.clearUserDataAndNavigateToLogin()
            } else {
                print("Error loading favorites: \(error)")
            }
        }
    }

    func loadMovies(page: Int = 1) {
        guard !isLoading, hasMorePages else { return }

        isLoading = true
        loadingIndicator.startAnimating()

        networkService.loadMovies(page: page) { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            self.loadingIndicator.stopAnimating()
            self.handleMoviesResult(result, page: page)
        }
    }

    private func handleMoviesResult(_ result: Result<MovieResponse, Error>, page: Int) {
        switch result {
        case .success(let movieResponse):
            if page == 1 {
                if let firstMovie = movieResponse.movies.first {
                    self.promotedMovie = firstMovie
                    self.setupPromotedBanner(with: firstMovie)
                }
                self.allMovies = Array(movieResponse.movies.dropFirst())
            } else {
                self.allMovies.append(contentsOf: movieResponse.movies)
            }

            self.hasMorePages = page < movieResponse.pageInfo.pageCount
            self.currentPage = page

            self.galleryTableView.reloadData()
            self.updateTableViewHeight()

        case .failure(let error):
            if let afError = error as? AFError,
               let statusCode = afError.responseCode, statusCode == 401 {
                self.clearUserDataAndNavigateToLogin()
            } else {
                print("Error loading movies: \(error)")
            }
        }
    }

    func removeFromFavorites(movieId: String) {
        networkService.removeFromFavorites(movieId: movieId) { [weak self] result in
            switch result {
            case .success:
                self?.favoriteMovies.removeAll { $0.id == movieId }
                self?.updateFavoritesSection()
            case .failure(let error):
                print("Error removing from favorites: \(error)")
            }
        }
    }
}

extension MainViewController {
    private func setupPromotedBanner(with movie: Movie) {
        loadImage(from: movie.poster, into: promotedBackgroundImageView)
    }

    func updateFavoritesSection() {
        let hasFavorites = !favoriteMovies.isEmpty
        favoritesSectionLabel.isHidden = !hasFavorites
        favoritesCollectionView.isHidden = !hasFavorites
        updateSectionConstraints()

        if hasFavorites {
            favoritesCollectionView.reloadData()
        }
    }

    func updateSectionConstraints() {
        let hasFavorites = !favoriteMovies.isEmpty
        gallerySectionTopConstraint?.isActive = false

        if hasFavorites {
            gallerySectionTopConstraint = gallerySectionLabel.topAnchor.constraint(
                equalTo: favoritesCollectionView.bottomAnchor, constant: 24)
        } else {
            gallerySectionTopConstraint = gallerySectionLabel.topAnchor.constraint(
                equalTo: promotedBannerView.bottomAnchor, constant: 24)
        }

        gallerySectionTopConstraint?.isActive = true

        UIView.animate(withDuration: 0.2) {
            self.view.layoutIfNeeded()
        }
    }

    func updateTableViewHeight() {
        let rowHeight = Self.galleryRowHeight
        let tableViewHeight = CGFloat(allMovies.count) * rowHeight
        galleryTableViewHeightConstraint?.constant = tableViewHeight
    }

    private func loadImage(from urlString: String?, into imageView: UIImageView) {
        guard let urlString = urlString, let url = URL(string: urlString) else {
            imageView.image = UIImage(named: "placeholder")
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                    let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                imageView.image = image
            }
        }.resume()
    }

    private func clearUserDataAndNavigateToLogin() {
        keyChain.delete("accesToken")

        let loginVC = LoginViewController()
        let navController = UINavigationController(rootViewController: loginVC)

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = navController
        }
    }
}
