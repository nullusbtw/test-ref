//
//  MainViewController+Delegates.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit

extension MainViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return favoriteMovies.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FavoriteMovieCell",
                                                            for: indexPath) as? FavoriteMovieCell else {
            return UICollectionViewCell()
        }

        let movie = favoriteMovies[indexPath.item]
        cell.configure(with: movie)
        cell.onDelete = { [weak self] in
            self?.removeFromFavorites(movieId: movie.id)
        }

        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let movie = favoriteMovies[indexPath.item]
        let movieVC = MovieDetailViewController(movieId: movie.id)
        navigationController?.pushViewController(movieVC, animated: true)
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView == favoritesCollectionView else { return }

        let centerX = scrollView.contentOffset.x + scrollView.frame.width / 2

        for cell in favoritesCollectionView.visibleCells {
            let cellCenterX = cell.center.x - scrollView.contentOffset.x
            let distanceFromCenter = abs(cellCenterX - scrollView.frame.width / 2)
            let scale = max(0.8, 1 - distanceFromCenter / scrollView.frame.width)

            UIView.animate(withDuration: 0.2) {
                cell.transform = CGAffineTransform(scaleX: scale, y: scale)
            }
        }
    }
}

extension MainViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return allMovies.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "GalleryMovieCell",
                                                       for: indexPath) as? GalleryMovieCell else {
            return UITableViewCell()
        }

        let movie = allMovies[indexPath.row]
        cell.configure(with: movie)

        if indexPath.row == allMovies.count - 3 && hasMorePages && !isLoading {
            loadMovies(page: currentPage + 1)
        }

        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return Self.galleryRowHeight
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = allMovies[indexPath.row]
        let movieVC = MovieDetailViewController(movieId: movie.id)
        navigationController?.pushViewController(movieVC, animated: true)
    }
}
