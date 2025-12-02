//
//  MovieDetailView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct MovieDetailView: View {
    @StateObject private var vm: MovieDetailViewModel

    init(movieId: String, repo: PotterRepository? = nil, initialMovie: Movie? = nil) {
        _vm = StateObject(wrappedValue: MovieDetailViewModel(movieId: movieId, repo: repo, initialMovie: initialMovie))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.movie == nil {
                VStack { ProgressView(); Text("Loading movie...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.movie == nil {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if let movie = vm.movie {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .top, spacing: 12) {
                            BookCoverView(url: movie.imageURL)
                                .frame(width: 120, height: 170)
                                .cornerRadius(8)
                            VStack(alignment: .leading, spacing: 8) {
                                Text(movie.title).font(.title2).bold()
                                if let date = movie.releaseDate { Text(date).font(.caption).foregroundColor(.secondary) }
                                if let runtime = movie.runtime { Text("\(runtime) min").font(.caption).foregroundColor(.secondary) }
                            }
                        }

                        if let summary = movie.summary { Text(summary).foregroundColor(.secondary) }

                        Spacer(minLength: 24)
                    }.padding()
                }.refreshable { vm.load() }
            } else {
                Text("No movie").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.movie?.title ?? "Movie")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
