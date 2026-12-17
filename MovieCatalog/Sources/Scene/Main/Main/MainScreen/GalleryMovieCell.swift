//
//  GalleryMovieCell.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import UIKit

final class GalleryMovieCell: UITableViewCell {

    private lazy var containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .mainBackground
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        return view
    }()

    private lazy var posterImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 8
        imageView.layer.masksToBounds = true
        imageView.backgroundColor = .mainGray
        return imageView
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 2
        return label
    }()

    private lazy var detailsLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = .mainGray
        label.numberOfLines = 2
        return label
    }()

    private lazy var ratingView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        view.layer.masksToBounds = true
        return view
    }()

    private lazy var ratingLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none

        contentView.addSubview(containerView)
        containerView.addSubview(posterImageView)
        containerView.addSubview(titleLabel)
        containerView.addSubview(detailsLabel)
        containerView.addSubview(ratingView)
        ratingView.addSubview(ratingLabel)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            posterImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 3),
            posterImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            posterImageView.widthAnchor.constraint(equalToConstant: 100),
            posterImageView.heightAnchor.constraint(equalToConstant: 144),

            ratingView.trailingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 70),
            ratingView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12),
            ratingView.widthAnchor.constraint(equalToConstant: 56),
            ratingView.heightAnchor.constraint(equalToConstant: 28),

            ratingLabel.centerXAnchor.constraint(equalTo: ratingView.centerXAnchor),
            ratingLabel.centerYAnchor.constraint(equalTo: ratingView.centerYAnchor),

            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 1),
            titleLabel.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),

            detailsLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            detailsLabel.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            detailsLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            detailsLabel.bottomAnchor.constraint(lessThanOrEqualTo: ratingView.topAnchor, constant: -8)
        ])
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.name

        let year = movie.year.map { String($0) } ?? "N/A"
        let country = movie.country ?? "N/A"
        let genres = movie.genres?.map { $0.name }.joined(separator: ", ") ?? ""

        detailsLabel.text = "\(year), \(country)\n\(genres)"

        loadImage(from: movie.poster)

        let averageRating = calculateAverageRating(reviews: movie.reviews)
        ratingLabel.text = String(format: "%.1f", averageRating)

        ratingView.backgroundColor = colorForRating(averageRating)
    }

    private func loadImage(from urlString: String?) {
        guard let urlString = urlString, let url = URL(string: urlString) else {
            posterImageView.image = UIImage(named: "placeholder")
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self = self,
                  let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.posterImageView.image = image
            }
        }.resume()
    }

    private func calculateAverageRating(reviews: [Review]?) -> Double {
        guard let reviews = reviews, !reviews.isEmpty else { return 0.0 }

        let sum = reviews.reduce(0.0) { $0 + Double($1.rating) }
        return sum / Double(reviews.count)
    }

    private func colorForRating(_ rating: Double) -> UIColor {
        let normalizedRating = max(0, min(10, rating)) / 10.0

        let red = CGFloat(1.0 - normalizedRating)
        let green = CGFloat(normalizedRating)
        let blue: CGFloat = 0.0

        return UIColor(red: red, green: green, blue: blue, alpha: 0.8)
    }
}
