//
//  RecommendationCard.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI
// MARK: - RecommendationCard

struct RecommendationCard: View {
    let rec: HomeRecommendationViewModel.Recommendation

    init(rec: HomeRecommendationViewModel.Recommendation) {
        self.rec = rec
    }

    var body: some View {
        HStack(spacing: 12) {
            thumbnail
                .frame(width: 88, height: 120)
                .cornerRadius(8)
                .clipped()

            VStack(alignment: .leading, spacing: 6) {
                Text(rec.title)
                    .font(.headline)
                    .lineLimit(2)
                if let sub = rec.subtitle {
                    Text(sub)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(3)
                }
                Spacer()
                HStack {
                    Text(kindLabel)
                        .font(.caption)
                        .bold()
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(.thinMaterial)
                        .cornerRadius(8)
                    Spacer()
                }
            }
            .frame(maxHeight: 120)
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(12)
        .shadow(radius: 1)
    }

    private var kindLabel: String {
        switch rec {
        case .book: return "Book"
        case .character: return "Character"
        case .movie: return "Movie"
        case .potion: return "Potion"
        case .spell: return "Spell"
        }
    }

    @ViewBuilder
    private var thumbnail: some View {
        if let url = rec.imageURL {
            // Use AsyncImage (iOS 15+), or replace with your ImageLoader util if you have it
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    ZStack { Color(.systemGray5); ProgressView() }
                case .success(let img):
                    img
                        .resizable()
                        .scaledToFill()
                case .failure:
                    placeholder
                @unknown default:
                    placeholder
                }
            }
        } else {
            placeholder
        }
    }

    private var placeholder: some View {
        ZStack {
            Color(.systemGray5)
            Image(systemName: "photo")
                .font(.largeTitle)
                .foregroundColor(.white.opacity(0.7))
        }
    }
}
