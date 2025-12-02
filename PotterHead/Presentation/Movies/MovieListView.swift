//
//  MovieListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import SwiftUI

struct MovieListView: View {
    @StateObject private var vm = MovieListViewModel()

    var body: some View {
        Group {
            if vm.isLoading && vm.movies.isEmpty {
                VStack { ProgressView(); Text("Loading movies...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.movies.isEmpty {
                VStack(spacing: 8) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.refresh() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if vm.movies.isEmpty {
                Text("No movies found.").foregroundColor(.secondary)
            } else {
                List {
                    ForEach(vm.movies) { m in
                        NavigationLink(destination: MovieDetailView(movieId: m.id, initialMovie: m)) {
                            ListRowView(id: m.id, title: m.title, subtitle: m.summary, imageURL: m.imageURL, kind: "Movie")
                                .onAppear {
                                    if vm.movies.last?.id == m.id {
                                        Task { await vm.loadNext() }
                                    }
                                }
                        }
                    }
                    if vm.isLoading { HStack { Spacer(); ProgressView(); Spacer() } }
                    else if vm.hasMore {
                        HStack { Spacer(); Button("Load more") { Task { await vm.loadNext() } }; Spacer() }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Movies")
        .task { await vm.loadNext() }
        .toolbar { ToolbarItem(placement: .navigationBarTrailing) { Button("Refresh") { vm.refresh() } } }
    }
}


#Preview {
    MovieListView()
}
