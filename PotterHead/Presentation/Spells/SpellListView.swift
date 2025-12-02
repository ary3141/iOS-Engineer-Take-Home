//
//  SpellListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import SwiftUI

struct SpellListView: View {
    @StateObject private var vm = SpellListViewModel()

    var body: some View {
        Group {
            if vm.isLoading && vm.spells.isEmpty {
                VStack { ProgressView(); Text("Loading spells...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.spells.isEmpty {
                VStack {
                    Text("Error").font(.headline); Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.refresh() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if vm.spells.isEmpty {
                Text("No spells found.").foregroundColor(.secondary)
            } else {
                List {
                    ForEach(vm.spells) { s in
                        NavigationLink(destination: SpellDetailView(spellId: s.id, initialSpell: s)) {
                            ListRowView(id: s.id, title: s.name, subtitle: s.effect, imageURL: s.imageURL, kind: "Spell")
                                .onAppear {
                                    if vm.spells.last?.id == s.id {
                                        Task { await vm.loadNext() }
                                    }
                                }
                        }
                    }
                    if vm.isLoading { HStack { Spacer(); ProgressView(); Spacer() } }
                    else if vm.hasMore { HStack { Spacer(); Button("Load more") { Task { await vm.loadNext() } }; Spacer() } }
                }.listStyle(.plain)
            }
        }
        .navigationTitle("Spells")
        .task { await vm.loadNext() }
        .toolbar { ToolbarItem(placement: .navigationBarTrailing) { Button("Refresh") { vm.refresh() } } }
    }
}

#Preview {
    SpellListView()
}
