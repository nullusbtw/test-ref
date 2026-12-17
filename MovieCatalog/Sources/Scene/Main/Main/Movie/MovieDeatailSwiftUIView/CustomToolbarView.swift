//
//  CustomToolbarView.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import SwiftUI

struct CustomToolbarView: View {
    let offset: CGFloat
    let movieTitle: String
    let isFavorite: Bool
    let onBack: () -> Void
    let onToggleFavorite: () -> Void

    private var opacity: Double {
        let progress = -offset / 100
        return Double(min(max(progress, 0), 1))
    }

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(8)
            }

            Spacer()

            Text(movieTitle)
                .font(.headline)
                .foregroundColor(.white)
                .opacity(opacity)
                .lineLimit(1)

            Spacer()

            Button(action: onToggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 24))
                    .foregroundColor(.mainOrange)
                    .padding(8)
            }
        }
        .padding(.horizontal)
        .padding(.top, -30)
        .background(Color.mainBackground.opacity(opacity))
    }
}
