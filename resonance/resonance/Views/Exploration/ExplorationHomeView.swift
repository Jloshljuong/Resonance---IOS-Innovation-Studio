//
//  ExplorationHomeView.swift
//  resonance
//

import SwiftUI

struct ExplorationHomeView: View {
    @EnvironmentObject private var viewModel: AppViewModel
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            GeometryReader { geo in
                let horizontalPadding: CGFloat = 32
                let innerWidth = geo.size.width - horizontalPadding
                let columnWidth = MasonryMetrics.columnWidth(
                    totalWidth: geo.size.width,
                    horizontalPadding: horizontalPadding,
                    spacing: AppTheme.masonrySpacing
                )
                let posts = viewModel.explorationPosts()
                let masonryHeight = MasonryMetrics.totalHeight(
                    posts: posts,
                    columnWidth: columnWidth,
                    spacing: AppTheme.masonrySpacing
                )

                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        ExplorerTopBar(searchText: $viewModel.searchText) {
                            viewModel.showSideMenu = true
                        }

                        BoardFilterChips(selection: $viewModel.boardFilter)

                        GenreExploreStrip(genres: viewModel.genres, selectedGenreID: $viewModel.genreFilterID)

                        Text(viewModel.explorationSubtitle())
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        if posts.isEmpty {
                            ContentUnavailableView(
                                "Nothing in this slice yet",
                                systemImage: "rectangle.on.rectangle.angled",
                                description: Text("Try another filter, clear search, or pick another artist from the menu.")
                            )
                            .frame(maxWidth: .infinity, minHeight: 220)
                        } else {
                            TwoColumnMasonryLayout(spacing: AppTheme.masonrySpacing) {
                                ForEach(posts) { post in
                                    if let artist = viewModel.artistByID[post.artistID] {
                                        Button {
                                            path.append(artist.id)
                                        } label: {
                                            MoodBoardCardView(
                                                post: post,
                                                artist: artist,
                                                columnWidth: columnWidth,
                                                isSaved: viewModel.isSaved(post.id),
                                                onToggleSave: { viewModel.toggleSave(postID: post.id) }
                                            )
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                            .frame(width: innerWidth, height: masonryHeight)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Resonance")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: UUID.self) { artistID in
                if let artist = viewModel.artistByID[artistID] {
                    ArtistBoardDetailView(artist: artist)
                } else {
                    Text("This artist is unavailable.")
                        .foregroundStyle(.secondary)
                }
            }
            .sheet(isPresented: $viewModel.showSideMenu) {
                SideMenuSheet()
                    .presentationDetents([.medium])
            }
        }
    }
}

struct SideMenuSheet: View {
    @EnvironmentObject private var viewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("Your resonance") {
                    Label("Saved sparks: \(viewModel.savedPostIDs.count)", systemImage: "star.fill")
                }
                Section("Tuning") {
                    Button(role: .destructive) {
                        viewModel.signOutTasteReset()
                        dismiss()
                    } label: {
                        Label("Retune artists", systemImage: "arrow.triangle.2.circlepath")
                    }
                }
            }
            .navigationTitle("Menu")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
