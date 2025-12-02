//
//  BookChaptersView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct BookChaptersView: View {
    @StateObject private var vm: BookChaptersViewModel

    init(bookId: String, repo: PotterRepository? = nil, initialBook: Book? = nil) {
        _vm = StateObject(wrappedValue: BookChaptersViewModel(bookId: bookId, repo: repo, initialBook: initialBook))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.book == nil {
                VStack { ProgressView(); Text("Loading book...").foregroundColor(.secondary) }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let err = vm.errorMessage, vm.book == nil {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }
                .padding()
            } else if let book = vm.book {
                List {
                    // header section
                    Section {
                        HStack(alignment: .top, spacing: 12) {
                            BookCoverView(url: book.imageURL)
                                .frame(width: 90, height: 130)
                                .cornerRadius(8)
                            VStack(alignment: .leading, spacing: 6) {
                                Text(book.title).font(.headline).fixedSize(horizontal: false, vertical: true)
                                if let pub = book.publishedAt { Text(pub).font(.caption).foregroundColor(.secondary) }
                                if let publisher = book.publisher { Text(publisher).font(.caption).foregroundColor(.secondary) }
                                if let summary = book.summary { Text(summary).font(.subheadline).foregroundColor(.secondary).lineLimit(4) }
                            }
                        }
                        .padding(.vertical, 6)
                    }

                    // chapters section
                    Section(header: Text("Chapters (\(vm.chapters.count))")) {
                        if vm.chapters.isEmpty {
                            if vm.isLoading {
                                HStack { Spacer(); ProgressView(); Spacer() }
                            } else {
                                Text("No chapters available.").foregroundColor(.secondary)
                            }
                        } else {
                            ForEach(vm.chapters) { ch in
                                NavigationLink(destination: ChapterDetailView(bookId: book.id, chapterId: ch.id, initialChapter: ch)) {
                                    VStack(alignment: .leading) {
                                        Text(ch.title).font(.subheadline).bold()
                                        if let s = ch.summary { Text(s).font(.caption).foregroundColor(.secondary).lineLimit(2) }
                                    }
                                    .padding(.vertical, 6)
                                }
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .refreshable { vm.load() }
            } else {
                Text("No data").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.book?.title ?? "Book")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
