//
//  CharacterListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 02/12/25.
//

import SwiftUI

struct CharacterListView: View {
    @StateObject private var vm = CharacterListViewModel()

    var body: some View {
        Group {
            if vm.isLoading && vm.characters.isEmpty {
                VStack { ProgressView(); Text("Loading characters...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.characters.isEmpty {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary).multilineTextAlignment(.center)
                    Button("Retry") { vm.refresh() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if vm.characters.isEmpty {
                Text("No characters found.").foregroundColor(.secondary)
            } else {
                List {
                    // optional toolbar-like header inside list
                    Section {
                        HStack {
                            Text("Sort")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Button {
                                vm.toggleSort()
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: vm.sortAscending ? "arrow.up" : "arrow.down")
                                    Text(vm.sortAscending ? "A → Z" : "Z → A")
                                }
                                .padding(.vertical, 6)
                                .padding(.horizontal, 10)
                                .background(.thinMaterial)
                                .cornerRadius(8)
                            }
                        }
                        .padding(.vertical, 4)
                    }

                    ForEach(vm.characters) { ch in
                        NavigationLink(destination: CharacterDetailView(characterId: ch.id, initialCharacter: ch)) {
                            HStack(spacing: 12) {
                                // thumbnail if present
                                if let url = ch.imageURL {
                                    AsyncImage(url: url) { phase in
                                        switch phase {
                                        case .empty: ZStack { Color(.systemGray5); ProgressView() }
                                        case .success(let img): img.resizable().scaledToFill()
                                        case .failure: ZStack { Color(.systemGray5); Image(systemName: "person.fill") }
                                        @unknown default: ZStack { Color(.systemGray5); Image(systemName: "person.fill") }
                                        }
                                    }
                                    .frame(width: 56, height: 56)
                                    .cornerRadius(8)
                                    .clipped()
                                } else {
                                    ZStack {
                                        Color(.systemGray5)
                                        Image(systemName: "person.fill").foregroundColor(.white)
                                    }
                                    .frame(width: 56, height: 56)
                                    .cornerRadius(8)
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(ch.name).font(.headline)
                                    if let house = ch.house { Text(house).font(.subheadline).foregroundColor(.secondary) }
                                    else if let species = ch.species { Text(species).font(.subheadline).foregroundColor(.secondary) }
                                }

                                Spacer()
                            }
                            .padding(.vertical, 6)
                        }
                        .onAppear {
                            if vm.characters.last?.id == ch.id {
                                Task { await vm.loadNext() }
                            }
                        }
                    }

                    if vm.isLoading {
                        HStack { Spacer(); ProgressView(); Spacer() }
                    } else if vm.hasMore {
                        HStack { Spacer(); Button("Load more") { Task { await vm.loadNext() } }; Spacer() }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Characters")
        .task { await vm.loadNext() }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { vm.refresh() } label: { Image(systemName: "arrow.clockwise") }
            }
        }
    }
}


#Preview {
    CharacterListView()
}
