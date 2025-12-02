//
//  LoadingView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import SwiftUI

struct LoadingView: View {
    var title: String? = nil
    var skeletonCount: Int = 0

    var body: some View {
        VStack(spacing: 12) {
            if let title {
                Text(title)
                    .font(.headline)
                    .accessibilityIdentifier("loading_title")
            }

            ProgressView()
                .progressViewStyle(CircularProgressViewStyle())
                .scaleEffect(1.1)
                .accessibilityLabel("Loading")

            if skeletonCount > 0 {
                VStack(spacing: 10) {
                    ForEach(0..<skeletonCount, id: \.self) { _ in
                        HStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 8)
                                .frame(width: 56, height: 56)
                                .opacity(0.15)
                            VStack(alignment: .leading, spacing: 6) {
                                RoundedRectangle(cornerRadius: 4)
                                    .frame(height: 12)
                                    .opacity(0.15)
                                RoundedRectangle(cornerRadius: 4)
                                    .frame(width: 120, height: 10)
                                    .opacity(0.12)
                            }
                            Spacer()
                        }
                        .redacted(reason: .placeholder)
                    }
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
    }
}

struct LoadingView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            LoadingView(title: "Fetching Books...", skeletonCount: 3)
            LoadingView(title: "Loading...", skeletonCount: 0)
        }
        .previewLayout(.sizeThatFits)
    }
}
