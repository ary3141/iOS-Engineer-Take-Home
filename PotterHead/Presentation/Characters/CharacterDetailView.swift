//
//  CharacterDetailView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


import SwiftUI

struct CharacterDetailView: View {
    @StateObject private var vm: CharacterDetailViewModel

    init(characterId: String, repo: PotterRepository? = nil, initialCharacter: Character? = nil) {
        _vm = StateObject(wrappedValue: CharacterDetailViewModel(characterId: characterId, repo: repo, initialCharacter: initialCharacter))
    }

    var body: some View {
        Group {
            if vm.isLoading && vm.character == nil {
                VStack { ProgressView(); Text("Loading character...").foregroundColor(.secondary) }
            } else if let err = vm.errorMessage, vm.character == nil {
                VStack(spacing: 12) {
                    Text("Error").font(.headline)
                    Text(err).foregroundColor(.secondary)
                    Button("Retry") { vm.retry() }.buttonStyle(.borderedProminent)
                }.padding()
            } else if let ch = vm.character {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .top, spacing: 12) {
                            if let url = ch.imageURL {
                                AsyncImage(url: url) { phase in
                                    switch phase {
                                    case .empty: ZStack { Color(.systemGray5); ProgressView() }
                                    case .success(let img): img.resizable().scaledToFit()
                                    case .failure: ZStack { Color(.systemGray5); Image(systemName: "person.fill") }
                                    @unknown default: ZStack { Color(.systemGray5); Image(systemName: "person.fill") }
                                    }
                                }
                                .frame(width: 140, height: 180)
                                .cornerRadius(8)
                            } else {
                                ZStack { Color(.systemGray5); Image(systemName: "person.fill").foregroundColor(.white) }
                                    .frame(width: 140, height: 180)
                                    .cornerRadius(8)
                            }

                            VStack(alignment: .leading, spacing: 6) {
                                Text(ch.name).font(.title2).bold()
                                if let house = ch.house { Text("House: \(house)").font(.caption).foregroundColor(.secondary) }
                                if let species = ch.species { Text("Species: \(species)").font(.caption).foregroundColor(.secondary) }
                                if let gender = ch.gender { Text("Gender: \(gender)").font(.caption).foregroundColor(.secondary) }
                                if let birth = ch.birth { Text("Born: \(birth)").font(.caption).foregroundColor(.secondary) }
                            }
                        }

                        if let bio = ch.bio { Text(bio).foregroundColor(.secondary) }

                        Spacer(minLength: 24)
                    }
                    .padding()
                }
                .refreshable { vm.load() }
            } else {
                Text("No character").foregroundColor(.secondary)
            }
        }
        .navigationTitle(vm.character?.name ?? "Character")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.load() }
    }
}
