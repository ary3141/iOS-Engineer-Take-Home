//
//  SpellDetailView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct SpellDetailView: View {
    @StateObject private var vm: SpellDetailViewModel

    init(spellId: String, repo: PotterRepository? = nil, initialSpell: Spell? = nil) {
        _vm = StateObject(wrappedValue: SpellDetailViewModel(spellId: spellId, repo: repo, initialSpell: initialSpell))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.spell == nil {
                VStack { ProgressView(); Text("Loading spell...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.spell == nil {
                VStack { Text("Error").font(.headline); Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if let s = vm.spell {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            BookCoverView(url: s.imageURL).frame(width: 100, height: 140).cornerRadius(8)
                            VStack(alignment: .leading) {
                                Text(s.name).font(.title2).bold()
                                if let inc = s.incantation { Text(inc).font(.caption).foregroundColor(.secondary) }
                                if let type = s.type { Text(type).font(.caption).foregroundColor(.secondary) }
                            }
                        }
                        if let effect = s.effect { Text(effect).foregroundColor(.secondary) }
                        Spacer(minLength: 24)
                    }.padding()
                }
                .refreshable { vm.load() }
            } else {
                Text("No spell").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.spell?.name ?? "Spell")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
