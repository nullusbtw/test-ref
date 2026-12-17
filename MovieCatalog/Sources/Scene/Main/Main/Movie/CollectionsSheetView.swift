//
//  CollectionsSheetView.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import SwiftUI

struct CollectionsSheetView: View {
    let movieId: String
    let onCollectionSelected: (String) -> Void
    @Environment(\.dismiss) private var dismiss

    @State private var collections: [MovieCollectionSecond] = []
    @State private var isLoading = false

    var body: some View {
        NavigationView {
            Group {
                if isLoading {
                    ProgressView()
                } else if collections.isEmpty {
                    Text("Нет доступных коллекций")
                        .foregroundColor(.gray)
                } else {
                    List(collections) { collection in
                        Button(collection.name) {
                            onCollectionSelected(collection.id)
                            dismiss()
                        }
                    }
                }
            }
            .navigationTitle("Добавить в коллекцию")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                }
            }
        }
        .onAppear {
            loadCollections()
        }
    }

    private func loadCollections() {
        isLoading = true
        isLoading = false
    }
}

struct MovieCollectionSecond: Identifiable {
    let id: String
    let name: String
}
