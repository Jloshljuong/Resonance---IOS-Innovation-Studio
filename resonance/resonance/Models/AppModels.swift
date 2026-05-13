//
//  AppModels.swift
//  resonance
//

import SwiftUI

struct Genre: Identifiable, Hashable, Sendable {
    let id: UUID
    let name: String
}

struct Artist: Identifiable, Sendable {
    let id: UUID
    let name: String
    let genreID: UUID
    let relatedArtistIDs: [UUID]
    let heroImageName: String?
    let accent: Color
}

enum MoodMediaKind: String, Sendable {
    case photo
    case text
    case video
}

enum CardAspect: Sendable {
    case square
    case tall
    case wide
    case banner

    var unitHeight: CGFloat {
        switch self {
        case .square: return 1
        case .tall: return 1.55
        case .wide: return 0.62
        case .banner: return 0.52
        }
    }
}

enum PostSource: String, Sendable {
    case artist
    case relatedEcho
    case fanCommunity
}

struct MoodBoardPost: Identifiable, Sendable {
    let id: UUID
    let artistID: UUID
    let title: String
    let subtitle: String?
    let kind: MoodMediaKind
    let aspect: CardAspect
    let imageSeed: String
    let textBackground: Color?
    let isArchived: Bool
    let hasLabel: Bool
    let source: PostSource
}

enum BoardFilter: String, CaseIterable, Identifiable {
    case boards = "Boards"
    case archived = "Archived"
    case label = "Label"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .boards: return "star.fill"
        case .archived: return "clock.fill"
        case .label: return "tag.fill"
        }
    }
}

enum SortOption: String, CaseIterable, Identifiable, Hashable {
    case mostRecent = "Most Recent"
    case oldest = "Oldest"
    case curated = "Curated for you"

    var id: String { rawValue }
}
