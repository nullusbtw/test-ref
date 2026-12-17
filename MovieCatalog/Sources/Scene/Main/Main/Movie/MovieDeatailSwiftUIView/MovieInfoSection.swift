//
//  MovieInfoSection.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import SwiftUI

struct MovieInfoSection: View {
    let movie: Movie

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("О фильме")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)

            VStack(alignment: .leading, spacing: 2) {
                if let year = movie.year {
                    MovieInfoRow(title: "Год", value: "\(year)")
                }

                if let country = movie.country {
                    MovieInfoRow(title: "Страна", value: country)
                }

                if let time = movie.time {
                    MovieInfoRow(title: "Время", value: "\(time) мин")
                }

                if let tagline = movie.tagline, !tagline.isEmpty {
                    MovieInfoRow(title: "Слоган", value: tagline)
                }

                if let director = movie.director {
                    MovieInfoRow(title: "Режиссер", value: director)
                }

                if let budget = movie.budget, budget > 0 {
                    MovieInfoRow(title: "Бюджет", value: "\(formatCurrency(budget))")
                }

                if let fees = movie.fees, fees > 0 {
                    MovieInfoRow(title: "Сборы в мире", value: "\(formatCurrency(fees))")
                }

                if let ageLimit = movie.ageLimit, ageLimit > 0 {
                    MovieInfoRow(title: "Возраст", value: "\(ageLimit)+")
                }
            }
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

struct MovieInfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.gray)
                .frame(width: 100, alignment: .leading)

            Text(value)
                .font(.body)
                .foregroundColor(.white)
                .multilineTextAlignment(.leading)

            Spacer()
        }
        .padding(.vertical, 4)
    }
}
