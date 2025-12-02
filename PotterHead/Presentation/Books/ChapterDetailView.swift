//
//  ChapterDetailView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct ChapterDetailView: View {
    @StateObject private var vm: ChapterDetailViewModel

    init(bookId: String, chapterId: String, repo: PotterRepository? = nil, initialChapter: Chapter? = nil) {
        _vm = StateObject(wrappedValue: ChapterDetailViewModel(bookId: bookId, chapterId: chapterId, repo: repo, initialChapter: initialChapter))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.chapter == nil {
                VStack { ProgressView(); Text("Loading chapter...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.chapter == nil {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if let ch = vm.chapter {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(ch.title).font(.title2).bold()
                        Text("Position: \(ch.position)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        if let s = ch.summary { Text(s).foregroundColor(.secondary) }
                        Spacer()
                    }
                    .padding()
                }
                .refreshable { vm.load() }
            } else {
                Text("No chapter").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.chapter?.title ?? "Chapter")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
