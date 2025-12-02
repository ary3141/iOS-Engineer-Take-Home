//
//  PotionDetailView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct PotionDetailView: View {
    @StateObject private var vm: PotionDetailViewModel

    init(potionId: String, repo: PotterRepository? = nil, initialPotion: Potion? = nil) {
        _vm = StateObject(wrappedValue: PotionDetailViewModel(potionId: potionId, repo: repo, initialPotion: initialPotion))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.potion == nil {
                VStack { ProgressView(); Text("Loading potion...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.potion == nil {
                VStack { Text("Error").font(.headline); Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if let p = vm.potion {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            BookCoverView(url: p.imageURL).frame(width: 110, height: 150).cornerRadius(8)
                            VStack(alignment: .leading) {
                                Text(p.name).font(.title2).bold()
                                if let diff = p.difficulty { Text("Difficulty: \(diff)").font(.caption).foregroundColor(.secondary) }
                                if let effect = p.effect { Text(effect).font(.subheadline).foregroundColor(.secondary) }
                            }
                        }
                        if let desc = p.description { Text(desc).foregroundColor(.secondary) }
                        Spacer(minLength: 24)
                    }.padding()
                }.refreshable { vm.load() }
            } else {
                Text("No potion").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.potion?.name ?? "Potion")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
