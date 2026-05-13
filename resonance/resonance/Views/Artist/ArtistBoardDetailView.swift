//
//  ArtistBoardDetailView.swift
//  resonance
//

import SwiftUI

private enum ArtistBoardWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

struct ArtistBoardDetailView: View {
    let artist: Artist
    @EnvironmentObject private var viewModel: AppViewModel
    @State private var sort: SortOption = .mostRecent
    @State private var creatorOnly: Bool = false
    @State private var measuredScrollWidth: CGFloat = 0

    var body: some View {
        let outerWidth = resolvedOuterWidth
        let horizontalPadding: CGFloat = 32
        let innerWidth = outerWidth - horizontalPadding
        let columnWidth = MasonryMetrics.columnWidth(
            totalWidth: outerWidth,
            horizontalPadding: horizontalPadding,
            spacing: AppTheme.masonrySpacing
        )
        let posts = viewModel.posts(for: artist.id, sort: sort, creatorOnly: creatorOnly)
        let masonryHeight = MasonryMetrics.totalHeight(
            posts: posts,
            columnWidth: columnWidth,
            spacing: AppTheme.masonrySpacing
        )

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                heroBanner(columnWidth: innerWidth)

                HStack {
                    Menu {
                        Picker("Sort", selection: $sort) {
                            ForEach(SortOption.allCases) { option in
                                Text(option.rawValue).tag(option)
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Text("Sort by: \(sort.rawValue)")
                                .font(.subheadline.weight(.semibold))
                            Image(systemName: "chevron.down")
                                .font(.caption.weight(.bold))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(AppTheme.lavenderMuted.opacity(0.65))
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }

                    Spacer(minLength: 12)

                    Button {
                        creatorOnly.toggle()
                    } label: {
                        Text(creatorOnly ? "Creator only" : "Everyone")
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(creatorOnly ? AppTheme.lavender : AppTheme.lavenderMuted.opacity(0.65))
                            .foregroundStyle(creatorOnly ? Color.white : AppTheme.lavenderDeep)
                            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }

                RelatedArtistsStrip(anchorArtist: artist)

                TwoColumnMasonryLayout(spacing: AppTheme.masonrySpacing) {
                    ForEach(posts) { post in
                        MoodBoardCardView(
                            post: post,
                            artist: artist,
                            columnWidth: columnWidth,
                            isSaved: viewModel.isSaved(post.id),
                            onToggleSave: { viewModel.toggleSave(postID: post.id) }
                        )
                    }
                }
                .frame(width: innerWidth, height: masonryHeight)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 28)
            .background(
                GeometryReader { proxy in
                    Color.clear.preference(key: ArtistBoardWidthKey.self, value: proxy.size.width)
                }
            )
        }
        .onPreferenceChange(ArtistBoardWidthKey.self) { newWidth in
            guard newWidth > 1, abs(newWidth - measuredScrollWidth) > 0.5 else { return }
            measuredScrollWidth = newWidth
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(artist.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var resolvedOuterWidth: CGFloat {
        measuredScrollWidth > 1 ? measuredScrollWidth : 390
    }

    private func heroBanner(columnWidth: CGFloat) -> some View {
        ZStack(alignment: .bottomLeading) {
            AsyncImage(url: heroURL(width: Int(columnWidth * 2))) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    artist.accent.opacity(0.55)
                }
            }
            .frame(height: 240)
            .clipped()

            LinearGradient(
                colors: [.black.opacity(0.65), .black.opacity(0.05)],
                startPoint: .bottom,
                endPoint: .top
            )

            VStack(alignment: .leading, spacing: 6) {
                Text(artist.name)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                if let genre = viewModel.genreByID[artist.genreID] {
                    Text(genre.name.uppercased())
                        .font(.caption.weight(.heavy))
                        .foregroundStyle(.white.opacity(0.85))
                }
            }
            .padding(18)
        }
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .shadow(color: Color.black.opacity(0.12), radius: 16, y: 10)
    }

    private func heroURL(width: Int) -> URL {
        let seed = viewModel.allPosts.first { $0.artistID == artist.id }?.imageSeed ?? artist.name
        return ImageURLBuilder.picsum(seed: seed, width: max(200, width), height: 480)
    }
}

// MARK: - Related artists (exploration)

private struct RelatedArtistsStrip: View {
    @EnvironmentObject private var viewModel: AppViewModel
    let anchorArtist: Artist

    var body: some View {
        let peers = viewModel.relatedArtists(for: anchorArtist.id)
        if peers.isEmpty {
            EmptyView()
        } else {
            VStack(alignment: .leading, spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Related artists")
                        .font(.headline.weight(.semibold))
                    Text("Scene neighbors, shared genres, and a few hops out—tap to open another board.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 14) {
                        ForEach(peers) { peer in
                            NavigationLink {
                                ArtistBoardDetailView(artist: peer)
                            } label: {
                                RelatedArtistAvatarCell(
                                    artist: peer,
                                    genreName: viewModel.genreByID[peer.genreID]?.name ?? "",
                                    imageSeed: viewModel.heroImageSeed(for: peer.id)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 6)
                    .padding(.trailing, 4)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.lavenderMuted.opacity(0.35))
            .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
        }
    }
}

private struct RelatedArtistAvatarCell: View {
    let artist: Artist
    let genreName: String
    let imageSeed: String?

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [artist.accent.opacity(0.95), artist.accent.opacity(0.45)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 78, height: 78)

                if let seed = imageSeed {
                    AsyncImage(url: ImageURLBuilder.picsum(seed: seed, width: 220, height: 220)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                        default:
                            Color.clear
                        }
                    }
                    .frame(width: 78, height: 78)
                    .clipShape(Circle())
                    .overlay {
                        Circle().stroke(Color.white.opacity(0.35), lineWidth: 2)
                    }
                }
            }

            Text(artist.name)
                .font(.caption.weight(.semibold))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .frame(width: 96)

            Text(genreName.uppercased())
                .font(.caption2.weight(.bold))
                .foregroundStyle(AppTheme.lavenderDeep.opacity(0.85))
                .lineLimit(1)
                .frame(width: 96)
        }
    }
}
