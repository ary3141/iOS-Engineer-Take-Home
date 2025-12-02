//
//  PlaceholderImage.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import SwiftUI

struct PlaceholderImage: View {
    enum ContentMode {
        case fit, fill
    }

    let url: URL?
    let systemFallbackName: String
    let assetFallbackName: String?
    let size: CGSize
    let cornerRadius: CGFloat
    let contentMode: ContentMode

    init(url: URL?,
         systemFallbackName: String = "photo",
         assetFallbackName: String? = nil,
         size: CGSize = CGSize(width: 80, height: 80),
         cornerRadius: CGFloat = 8,
         contentMode: ContentMode = .fill)
    {
        self.url = url
        self.systemFallbackName = systemFallbackName
        self.assetFallbackName = assetFallbackName
        self.size = size
        self.cornerRadius = cornerRadius
        self.contentMode = contentMode
    }

    var body: some View {
        Group {
            if let url {
                AsyncImage(url: url, transaction: Transaction(animation: .easeInOut)) { phase in
                    switch phase {
                    case .empty:
                        placeholderView
                            .redacted(reason: .placeholder)
                    case .success(let image):
                        imageView(image: image)
                    case .failure:
                        fallbackView
                    @unknown default:
                        fallbackView
                    }
                }
            } else {
                fallbackView
            }
        }
        .frame(width: size.width, height: size.height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .accessibilityIdentifier("placeholder_image")
    }

    @ViewBuilder
    private var placeholderView: some View {
        ZStack {
            Rectangle()
                .foregroundColor(.secondary.opacity(0.12))
            ProgressView()
        }
    }

    @ViewBuilder
    private func imageView(image: Image) -> some View {
        if contentMode == .fill {
            image
                .resizable()
                .scaledToFill()
                .clipped()
        } else {
            image
                .resizable()
                .scaledToFit()
        }
    }

    @ViewBuilder
    private var fallbackView: some View {
        if let asset = assetFallbackName, !asset.isEmpty {
            Image(asset)
                .resizable()
                .scaledToFill()
        } else {
            Image(systemName: systemFallbackName)
                .resizable()
                .scaledToFit()
                .padding(12)
                .foregroundColor(.secondary)
        }
    }
}

struct PlaceholderImage_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            PlaceholderImage(url: nil, assetFallbackName: nil, size: CGSize(width: 100, height: 140))
                .previewLayout(.sizeThatFits)
            PlaceholderImage(url: URL(string: "https://picsum.photos/200"),
                             assetFallbackName: nil,
                             size: CGSize(width: 120, height: 160))
                .previewLayout(.sizeThatFits)
        }
    }
}
