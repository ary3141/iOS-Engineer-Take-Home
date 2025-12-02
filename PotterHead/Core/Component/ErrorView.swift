//
//  ErrorView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//


import SwiftUI

struct ErrorView: View {
    let title: String
    let message: String?
    let retryTitle: String
    let onRetry: (() -> Void)?

    init(title: String = "Something went wrong",
         message: String? = nil,
         retryTitle: String = "Retry",
         onRetry: (() -> Void)? = nil)
    {
        self.title = title
        self.message = message
        self.retryTitle = retryTitle
        self.onRetry = onRetry
    }

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 56, height: 56)
                .foregroundStyle(.yellow, .primary)
                .accessibilityHidden(true)

            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
                .accessibilityIdentifier("error_title")

            if let message {
                Text(message)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .accessibilityIdentifier("error_message")
            }

            if let onRetry {
                Button(action: onRetry) {
                    Text(retryTitle)
                        .bold()
                        .frame(minWidth: 120)
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("error_retry_button")
                .padding(.top, 8)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.thinMaterial)
        .cornerRadius(12)
        .padding()
    }
}

struct ErrorView_Previews: PreviewProvider {
    static var previews: some View {
        ErrorView(title: "Network Error",
                  message: "Unable to reach PotterDB. Please check your connection.",
                  onRetry: { print("retry") })
            .previewLayout(.sizeThatFits)
    }
}
