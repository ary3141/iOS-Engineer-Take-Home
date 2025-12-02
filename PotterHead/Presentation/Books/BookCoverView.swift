//
//  BookCoverView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct BookCoverView: View {
    let url: URL?

    var body: some View {
        ZStack {
            if let url = url {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ZStack { Color(.systemGray5); ProgressView() }
                    case .success(let img):
                        img.resizable().scaledToFit()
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
    }

    private var placeholder: some View {
        ZStack { Color(.systemGray5); Image(systemName: "book").font(.largeTitle).foregroundColor(.white.opacity(0.8)) }
    }
}

struct ListRowView: View {
    let id: String
    let title: String
    let subtitle: String?
    let imageURL: URL?
    let kind: String

    var body: some View {
        HStack(spacing: 12) {
            if let url = imageURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty: ZStack { Color(.systemGray5); ProgressView() }
                    case .success(let img): img.resizable().scaledToFill()
                    case .failure: placeholder
                    @unknown default: placeholder
                    }
                }
                .frame(width: 64, height: 92)
                .cornerRadius(6)
                .clipped()
            } else {
                ZStack {
                    Color(.systemGray5)
                    Image(systemName: "book").foregroundColor(.white)
                }
                .frame(width: 64, height: 92)
                .cornerRadius(6)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline).lineLimit(2)
                if let sub = subtitle { Text(sub).font(.subheadline).foregroundColor(.secondary).lineLimit(3) }
                Spacer()
                Text(kind).font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 8)
    }

    private var placeholder: some View { Color(.systemGray5) }
}
