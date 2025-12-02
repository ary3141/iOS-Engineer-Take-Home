//
//  PotionListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import SwiftUI

struct PotionListView: View {
    @StateObject private var vm = PotionListViewModel()

    var body: some View {
        Group {
            if vm.isLoading && vm.potions.isEmpty {
                VStack { ProgressView(); Text("Loading potions...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.potions.isEmpty {
                VStack {
                    Text("Error").font(.headline); Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.refresh() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if vm.potions.isEmpty {
                Text("No potions found.").foregroundColor(.secondary)
            } else {
                List {
                    ForEach(vm.potions) { p in
                        NavigationLink(destination: PotionDetailView(potionId: p.id, initialPotion: p)) {
                            ListRowView(id: p.id, title: p.name, subtitle: p.effect, imageURL: p.imageURL, kind: "Potion")
                                .onAppear {
                                    if vm.potions.last?.id == p.id {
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
        .navigationTitle("Potions")
        .task { await vm.loadNext() }
        .toolbar { ToolbarItem(placement: .navigationBarTrailing) { Button("Refresh") { vm.refresh() } } }
    }
}

#Preview {
    PotionListView()
}
