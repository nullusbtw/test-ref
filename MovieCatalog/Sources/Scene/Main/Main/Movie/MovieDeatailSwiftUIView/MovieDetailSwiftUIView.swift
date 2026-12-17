//
//  MovieDetailSwiftUIView.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import SwiftUI

struct MovieDetailSwiftUIView: View {
    let movieId: String
    @StateObject private var viewModel = MovieDetailViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var offset: CGFloat = 0
    @State private var showCollectionsSheet = false
    @State private var showReviewDialog = false

    var body: some View {
        ZStack(alignment: .top) {
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(1.5)
                    .progressViewStyle(CircularProgressViewStyle(tint: .mainOrange))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let error = viewModel.error {
                VStack(spacing: 16) {
                    Text("Ошибка")
                        .font(.title2)
                        .foregroundColor(.white)

                    Text(error)
                        .font(.body)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)

                    Button("Повторить") {
                        viewModel.loadMovie(movieId: movieId)
                    }
                    .foregroundColor(.mainOrange)
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let movie = viewModel.movie {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .bottomLeading) {
                            AsyncImage(url: URL(string: movie.poster ?? "")) { phase in
                                switch phase {
                                case .empty:
                                    Rectangle()
                                        .fill(Color.gray)
                                        .frame(height: 500)
                                        .overlay(
                                            ProgressView()
                                                .foregroundColor(.mainOrange)
                                        )
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(height: 500)
                                        .clipped()
                                case .failure:
                                    Rectangle()
                                        .fill(Color.gray)
                                        .frame(height: 500)
                                        .overlay(
                                            Image(systemName: "photo")
                                                .foregroundColor(.white)
                                                .font(.system(size: 50))
                                        )
                                @unknown default:
                                    EmptyView()
                                }
                            }

                            LinearGradient(
                                gradient: Gradient(colors: [.clear, .mainBackground.opacity(0.8)]),
                                startPoint: .center,
                                endPoint: .bottom
                            )

                            VStack(alignment: .leading, spacing: 8) {
                                Text(movie.name)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .lineLimit(2)
                            }
                            .padding(.horizontal, 16)
                            .padding(.bottom, 20)
                        }
                        .frame(height: 500)

                        VStack(alignment: .leading, spacing: 24) {
                            if let description = movie.description, !description.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text(description)
                                        .font(.body)
                                        .foregroundColor(.gray)
                                        .lineSpacing(4)
                                }
                            }

                            Button(
                                action: {
                                    showCollectionsSheet = true
                                },
                                label: {
                                    Text("Добавить в коллекцию")
                                        .foregroundColor(.white)
                                        .fontWeight(.semibold)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.mainOrange)
                                        .cornerRadius(4)
                                }
                            )

                            MovieInfoSection(movie: movie)

                            if let genres = movie.genres, !genres.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Жанры")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)

                                    LazyVGrid(columns: [
                                        GridItem(.flexible()),
                                        GridItem(.flexible()),
                                        GridItem(.flexible())
                                    ], alignment: .leading, spacing: 6) {
                                        ForEach(genres, id: \.id) { genre in
                                            Text(genre.name)
                                                .font(.caption)
                                                .fontWeight(.medium)
                                                .foregroundColor(.white)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 4)
                                                .background(Color.mainOrange)
                                                .cornerRadius(4)
                                        }
                                    }
                                }
                            }

                            if let reviews = movie.reviews, !reviews.isEmpty {
                                ReviewsSectionView(
                                    reviews: reviews,
                                    movieId: movieId,
                                    onAddReview: {
                                        showReviewDialog = true
                                    },
                                    onReviewUpdated: {
                                        viewModel.loadMovie(movieId: movieId)
                                    }
                                )
                            }
                        }
                        .padding(16)
                    }
                    .background(Color.mainBackground)
                }
                .ignoresSafeArea()

                CustomToolbarView(
                    offset: offset,
                    movieTitle: movie.name,
                    isFavorite: viewModel.isFavorite,
                    onBack: { dismiss() },
                    onToggleFavorite: viewModel.toggleFavorite
                )
            }
        }
        .sheet(isPresented: $showCollectionsSheet) {
            CollectionsSheetView(
                movieId: movieId,
                onCollectionSelected: { collectionId in
                    print("Added to collection: \(collectionId)")
                }
            )
        }
        .sheet(isPresented: $showReviewDialog) {
            ReviewDialogView(movieId: movieId) { _, _, _ in
                viewModel.loadMovie(movieId: movieId)
            }
        }
        .onAppear {
            viewModel.loadMovie(movieId: movieId)
        }
        .alert("Ошибка", isPresented: .constant(viewModel.error != nil)) {
            Button("OK", role: .cancel) {
                viewModel.error = nil
            }
        } message: {
            Text(viewModel.error ?? "")
        }
    }

    private func formatCurrency(_ amount: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: amount)) ?? "\(amount)$"
    }
}
