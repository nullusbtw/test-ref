//
//  ReviewsSectionView.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import SwiftUI
import KeychainSwift

struct ReviewsSectionView: View {
    let reviews: [Review]
    let movieId: String
    let onAddReview: () -> Void
    let onReviewUpdated: () -> Void

    @State private var showEditDialog = false
    @State private var selectedReview: Review?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Отзывы")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Spacer()

                Button(action: onAddReview) {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(.mainOrange)
                        .padding(8)
                        .background(Color.grayIconSelectioncolor)
                        .clipShape(Circle())
                }
            }

            LazyVStack(spacing: 16) {
                ForEach(reviews, id: \.id) { review in
                    ReviewCell(
                        review: review,
                        onEdit: {
                            selectedReview = review
                            showEditDialog = true
                        },
                        onDelete: {
                            deleteReview(review)
                        }
                    )
                }
            }
        }
        .sheet(isPresented: $showEditDialog) {
            if let review = selectedReview {
                ReviewDialogView(
                    movieId: movieId,
                    review: review,
                    onSave: { _, _, _ in
                        onReviewUpdated()
                    },
                    onDelete: {
                        deleteReview(review)
                    }
                )
            }
        }
    }

    private func deleteReview(_ review: Review) {
        onReviewUpdated()
    }
}

struct ReviewCell: View {
    let review: Review
    let onEdit: (() -> Void)?
    let onDelete: (() -> Void)?

    @State private var showDeleteConfirmation = false

    private var isCurrentUserReview: Bool {
        let keychain = KeychainSwift()
        let currentUserId = keychain.get("accessToken")
        return review.author?.userId == currentUserId
    }

    init(review: Review, onEdit: (() -> Void)? = nil, onDelete: (() -> Void)? = nil) {
        self.review = review
        self.onEdit = onEdit
        self.onDelete = onDelete
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if review.isAnonymous == true {
                Image("profile_screen_icon")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
            } else {
                if let avatarUrl = review.author?.avatar, !avatarUrl.isEmpty {
                    AsyncImage(url: URL(string: avatarUrl)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 50, height: 50)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                        case .failure:
                            Image("profile_screen_icon")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                        @unknown default:
                            Image("profile_screen_icon")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                        }
                    }
                } else {
                    Image("profile_screen_icon")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                if review.isAnonymous == true {
                    Text("Анонимный пользователь")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                } else {
                    Text(review.author?.nickName ?? "Неизвестный пользователь")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                }

                if let reviewText = review.reviewText, !reviewText.isEmpty {
                    Text(reviewText)
                        .font(.body)
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                }

                if let date = review.createDateTime {
                    Text(formatDate(date))
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.top, 4)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.mainOrange)
                        .frame(width: 42, height: 28)

                    Text("\(review.rating)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                if isCurrentUserReview {
                    HStack(spacing: 12) {
                        Button {
                            onEdit?()
                        } label: {
                            Image(systemName: "pencil")
                                .font(.system(size: 16))
                                .foregroundColor(.mainOrange)
                                .padding(6)
                                .background(Color.grayIconSelectioncolor)
                                .clipShape(Circle())
                        }

                        Button {
                            showDeleteConfirmation = true
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 16))
                                .foregroundColor(.red)
                                .padding(6)
                                .background(Color.grayIconSelectioncolor)
                                .clipShape(Circle())
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color.mainBackground)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white, lineWidth: 1)
        )
        .cornerRadius(12)
        .alert("Удалить отзыв?", isPresented: $showDeleteConfirmation) {
            Button("Отмена", role: .cancel) { }
            Button("Удалить", role: .destructive) {
                onDelete?()
            }
        } message: {
            Text("Вы уверены, что хотите удалить этот отзыв?")
        }
    }

    private func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")

        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        if let date = formatter.date(from: dateString) {
            formatter.dateFormat = "dd.MM.yyyy"
            return formatter.string(from: date)
        }

        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        if let date = formatter.date(from: dateString) {
            formatter.dateFormat = "dd.MM.yyyy"
            return formatter.string(from: date)
        }

        return dateString
    }
}
