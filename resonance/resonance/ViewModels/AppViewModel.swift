//
//  AppViewModel.swift
//  resonance
//

import Combine
import Foundation
import SwiftUI

@MainActor
final class AppViewModel: ObservableObject {
    private static let onboardKey = "resonance.onboarded"
    private static let tasteKey = "resonance.tasteArtistIDs"

    let genres: [Genre]
    let artists: [Artist]
    let allPosts: [MoodBoardPost]

    @Published var hasCompletedOnboarding: Bool
    @Published var selectedArtistIDs: Set<UUID>
    @Published var searchText: String = ""
    @Published var boardFilter: BoardFilter = .boards
    @Published var savedPostIDs: Set<UUID> = []
    @Published var genreFilterID: UUID?
    @Published var showSideMenu: Bool = false

    lazy var artistByID: [UUID: Artist] = {
        Dictionary(uniqueKeysWithValues: artists.map { ($0.id, $0) })
    }()

    lazy var genreByID: [UUID: Genre] = {
        Dictionary(uniqueKeysWithValues: genres.map { ($0.id, $0) })
    }()

    init(
        genres: [Genre] = SeedCatalog.genres,
        artists: [Artist] = SeedCatalog.artists,
        allPosts: [MoodBoardPost] = SeedCatalog.posts
    ) {
        self.genres = genres
        self.artists = artists
        self.allPosts = allPosts
        hasCompletedOnboarding = UserDefaults.standard.bool(forKey: Self.onboardKey)
        if let data = UserDefaults.standard.data(forKey: Self.tasteKey),
           let decoded = try? JSONDecoder().decode([UUID].self, from: data) {
            selectedArtistIDs = Set(decoded)
        } else {
            selectedArtistIDs = []
        }
    }

    var tasteWebArtistIDs: Set<UUID> {
        var ids = selectedArtistIDs
        for id in selectedArtistIDs {
            guard let artist = artistByID[id] else { continue }
            for related in artist.relatedArtistIDs {
                ids.insert(related)
            }
            let genreID = artist.genreID
            for peer in artists where peer.genreID == genreID {
                ids.insert(peer.id)
            }
        }
        return ids
    }

    func explorationPosts() -> [MoodBoardPost] {
        let web = tasteWebArtistIDs
        var list = allPosts.filter { web.contains($0.artistID) }
        switch boardFilter {
        case .boards:
            list = list.filter { !$0.isArchived }
        case .archived:
            list = list.filter(\.isArchived)
        case .label:
            list = list.filter(\.hasLabel)
        }
        if let gid = genreFilterID {
            list = list.filter { artistByID[$0.artistID]?.genreID == gid }
        }
        if !searchText.isEmpty {
            let query = searchText.lowercased()
            list = list.filter { post in
                post.title.lowercased().contains(query)
                    || (post.subtitle?.lowercased().contains(query) ?? false)
                    || (artistByID[post.artistID]?.name.lowercased().contains(query) ?? false)
            }
        }
        return interleaveForExploration(list)
    }

    func posts(for artistID: UUID, sort: SortOption, creatorOnly: Bool) -> [MoodBoardPost] {
        var list = allPosts.filter { $0.artistID == artistID }
        if creatorOnly {
            list = list.filter { $0.source == .artist }
        }
        switch sort {
        case .mostRecent, .curated:
            break
        case .oldest:
            list.reverse()
        }
        return list
    }

    /// Artists surfaced for exploration: curated edges, reverse edges, genre peers, and short multi-hop paths.
    func relatedArtists(for artistID: UUID, limit: Int = 20) -> [Artist] {
        guard let current = artistByID[artistID] else { return [] }
        var ordered: [UUID] = []
        var seen: Set<UUID> = [artistID]

        func push(_ id: UUID) {
            guard id != artistID, artistByID[id] != nil, !seen.contains(id) else { return }
            seen.insert(id)
            ordered.append(id)
        }

        for id in current.relatedArtistIDs {
            push(id)
        }
        for other in artists where other.relatedArtistIDs.contains(artistID) {
            push(other.id)
        }
        for other in artists where other.genreID == current.genreID && other.id != artistID {
            push(other.id)
        }
        for rid in current.relatedArtistIDs {
            guard let neighbor = artistByID[rid] else { continue }
            for second in neighbor.relatedArtistIDs {
                push(second)
            }
        }
        let genrePeers = artists.filter { $0.genreID == current.genreID && $0.id != artistID }
        for peer in genrePeers {
            for rid in peer.relatedArtistIDs {
                push(rid)
            }
        }

        return ordered.prefix(limit).compactMap { artistByID[$0] }
    }

    func heroImageSeed(for artistID: UUID) -> String? {
        allPosts.first { $0.artistID == artistID }?.imageSeed
    }

    func toggleArtistSelection(_ id: UUID) {
        if selectedArtistIDs.contains(id) {
            selectedArtistIDs.remove(id)
        } else {
            selectedArtistIDs.insert(id)
        }
        persistTaste()
    }

    func finishOnboarding() {
        guard selectedArtistIDs.count >= 2 else { return }
        hasCompletedOnboarding = true
        UserDefaults.standard.set(true, forKey: Self.onboardKey)
        persistTaste()
    }

    func signOutTasteReset() {
        hasCompletedOnboarding = false
        selectedArtistIDs = []
        UserDefaults.standard.removeObject(forKey: Self.onboardKey)
        UserDefaults.standard.removeObject(forKey: Self.tasteKey)
    }

    func toggleSave(postID: UUID) {
        if savedPostIDs.contains(postID) {
            savedPostIDs.remove(postID)
        } else {
            savedPostIDs.insert(postID)
        }
    }

    func isSaved(_ postID: UUID) -> Bool {
        savedPostIDs.contains(postID)
    }

    func explorationSubtitle() -> String {
        let webCount = tasteWebArtistIDs.count
        let pickCount = selectedArtistIDs.count
        return "Your picks (\(pickCount)) · Expanded web (\(webCount) artists)"
    }

    private func persistTaste() {
        let payload = Array(selectedArtistIDs)
        if let data = try? JSONEncoder().encode(payload) {
            UserDefaults.standard.set(data, forKey: Self.tasteKey)
        }
    }

    private func interleaveForExploration(_ posts: [MoodBoardPost]) -> [MoodBoardPost] {
        var buckets: [UUID: [MoodBoardPost]] = [:]
        for post in posts {
            buckets[post.artistID, default: []].append(post)
        }
        var keys = Array(buckets.keys).shuffled()
        var output: [MoodBoardPost] = []
        while !buckets.isEmpty {
            var progressed = false
            for key in keys {
                guard var stack = buckets[key], !stack.isEmpty else { continue }
                output.append(stack.removeFirst())
                progressed = true
                if stack.isEmpty {
                    buckets[key] = nil
                } else {
                    buckets[key] = stack
                }
            }
            keys = Array(buckets.keys).shuffled()
            if !progressed { break }
        }
        return output
    }
}
