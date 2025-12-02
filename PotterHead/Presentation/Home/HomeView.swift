//
//  HomeView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeRecommendationViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {

                    // MARK: - Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Harry Potter Wiki")
                                .font(.largeTitle).bold()
                            Text("Explore books, characters, spells & more")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: { vm.refreshInBackground() }) {
                            Image(systemName: "arrow.clockwise")
                        }
                        .buttonStyle(.bordered)
                        .help("Refresh recommendation")
                    }
                    .padding(.horizontal)

                    // MARK: - Today's recommendation
                    Group {
                        if vm.isLoading {
                            HStack {
                                ProgressView()
                                Text("Loading recommendation...")
                                    .foregroundColor(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(10)
                            .padding(.horizontal)
                        } else if let err = vm.errorMessage {
                            VStack(spacing: 8) {
                                Text("Oops — something went wrong")
                                    .font(.headline)
                                Text(err)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .multilineTextAlignment(.center)
                                HStack {
                                    Button("Retry") { vm.fetchRecommendation(forceRefresh: true) }
                                        .buttonStyle(.borderedProminent)
                                    Button("Cached") { vm.fetchRecommendation(forceRefresh: false) }
                                        .buttonStyle(.bordered)
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.ultraThinMaterial)
                            .cornerRadius(10)
                            .padding(.horizontal)
                        } else if let rec = vm.recommendation {
                            NavigationLink(destination: DummyDetailView(title: rec.title, subtitle: rec.subtitle)) {
                                RecommendationCard(rec: rec)
                                    .padding(.horizontal)
                            }
                            .buttonStyle(.plain)
                        } else {
                            Button(action: { vm.fetchRecommendation(forceRefresh: true) }) {
                                Text("Get today's recommendation")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                            }
                            .buttonStyle(.borderedProminent)
                            .padding(.horizontal)
                        }
                    }

                    // MARK: - Menu
                    VStack(spacing: 12) {
                        menuItem(title: "Books", systemIcon: "book.fill") {
                            BookListView()
                        }
                        menuItem(title: "Characters", systemIcon: "person.fill") {
                            CharacterListView()
                        }
                        menuItem(title: "Movies", systemIcon: "film.fill") {
                            MovieListView()
                        }
                        menuItem(title: "Potions", systemIcon: "flame.fill") {
                            PotionListView()
                        }
                        menuItem(title: "Spells", systemIcon: "wand.and.stars") {
                            SpellListView()
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 40)
                }
                .padding(.top)
            }
            .navigationBarHidden(true)
            .onAppear { vm.fetchRecommendation() }
        }
    }

    // MARK: - Helpers

    @ViewBuilder
    private func menuItem<Destination: View>(title: String, systemIcon: String, @ViewBuilder destination: @escaping () -> Destination) -> some View {
        NavigationLink(destination: destination()) {
            HStack {
                Image(systemName: systemIcon)
                    .frame(width: 28, height: 28)
                Text(title).bold()
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding()
            .background(.thinMaterial)
            .cornerRadius(10)
        }
    }
}


// MARK: - DummyDetailView

struct DummyDetailView: View {
    let title: String
    let subtitle: String?

    init(title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }

    var body: some View {
        VStack(spacing: 12) {
            Text(title).font(.title).bold()
            if let s = subtitle { Text(s).foregroundColor(.secondary) }
            Spacer()
        }
        .padding()
        .navigationTitle(title)
    }
}

// MARK: - Preview

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView_PreviewWrapper()
    }

    // Provide a small mock repo and VM for preview so it doesn't call network.
    private struct HomeView_PreviewWrapper: View {
        var body: some View {
            HomeView()
                .environment(\.colorScheme, .light)
        }
    }
}
