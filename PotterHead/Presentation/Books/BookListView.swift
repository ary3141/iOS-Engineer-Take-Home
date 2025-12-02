//
//  BookListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct BookListView: View {
    @StateObject private var vm = BookListViewModel()

    var body: some View {
        Group {
            if vm.isLoading && vm.books.isEmpty {
                VStack(spacing: 8) {
                    ProgressView()
                    Text("Loading books...").foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let err = vm.errorMessage, vm.books.isEmpty {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary).multilineTextAlignment(.center)
                    Button("Retry") { vm.refresh() }.buttonStyle(.borderedProminent)
                }
                .padding()
            } else if vm.books.isEmpty {
                Text("No books found.").foregroundColor(.secondary)
            } else {
                List {
                    ForEach(vm.books) { book in
                        NavigationLink(destination: BookChaptersView(bookId: book.id, initialBook: book)) {
                            ListRowView(id: book.id,
                                        title: book.title,
                                        subtitle: book.summary,
                                        imageURL: book.imageURL,
                                        kind: "Book")
                                .onAppear {
                                    // trigger pagination when last appears
                                    if vm.books.last?.id == book.id {
                                        Task { await vm.loadNext() }
                                    }
                                }
                        }
                    }

                    if vm.isLoading {
                        HStack { Spacer(); ProgressView(); Spacer() }
                    } else if vm.hasMore {
                        HStack {
                            Spacer()
                            Button("Load more") { Task { await vm.loadNext() } }
                            Spacer()
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Books")
        .task { await vm.loadNext() }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Refresh") { vm.refresh() }
            }
        }
    }
}

#Preview {
    BookListView()
}
