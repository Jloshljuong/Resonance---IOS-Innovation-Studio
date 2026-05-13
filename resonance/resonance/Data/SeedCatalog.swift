//
//  SeedCatalog.swift
//  resonance
//

import SwiftUI

enum SeedCatalog {
    private static let genreIndie = UUID(uuidString: "A0000001-0001-4001-8001-000000000001")!
    private static let genreElectronic = UUID(uuidString: "A0000001-0001-4001-8001-000000000002")!
    private static let genreHiphop = UUID(uuidString: "A0000001-0001-4001-8001-000000000003")!
    private static let genreRnb = UUID(uuidString: "A0000001-0001-4001-8001-000000000004")!
    private static let genreAlt = UUID(uuidString: "A0000001-0001-4001-8001-000000000005")!

    private static let artistSpacey = UUID(uuidString: "B0000002-0002-4002-8002-000000000001")!
    private static let artistPorter = UUID(uuidString: "B0000002-0002-4002-8002-000000000002")!
    private static let artistKendrick = UUID(uuidString: "B0000002-0002-4002-8002-000000000003")!
    private static let artistFrank = UUID(uuidString: "B0000002-0002-4002-8002-000000000004")!
    private static let artistSza = UUID(uuidString: "B0000002-0002-4002-8002-000000000005")!
    private static let artistPhoebe = UUID(uuidString: "B0000002-0002-4002-8002-000000000006")!
    private static let artistAlt = UUID(uuidString: "B0000002-0002-4002-8002-000000000007")!
    private static let artistUrban = UUID(uuidString: "B0000002-0002-4002-8002-000000000008")!

    private static let postSpacey1 = UUID(uuidString: "C0000003-0003-4003-8003-000000000001")!
    private static let postSpacey2 = UUID(uuidString: "C0000003-0003-4003-8003-000000000002")!
    private static let postSpacey3 = UUID(uuidString: "C0000003-0003-4003-8003-000000000003")!
    private static let postSpacey4 = UUID(uuidString: "C0000003-0003-4003-8003-000000000004")!
    private static let postPorter1 = UUID(uuidString: "C0000003-0003-4003-8003-000000000005")!
    private static let postPorter2 = UUID(uuidString: "C0000003-0003-4003-8003-000000000006")!
    private static let postKendrick1 = UUID(uuidString: "C0000003-0003-4003-8003-000000000007")!
    private static let postFrank1 = UUID(uuidString: "C0000003-0003-4003-8003-000000000008")!
    private static let postSza1 = UUID(uuidString: "C0000003-0003-4003-8003-000000000009")!
    private static let postPhoebe1 = UUID(uuidString: "C0000003-0003-4003-8003-00000000000A")!
    private static let postAlt1 = UUID(uuidString: "C0000003-0003-4003-8003-00000000000B")!
    private static let postUrban1 = UUID(uuidString: "C0000003-0003-4003-8003-00000000000C")!

    static let genres: [Genre] = [
        Genre(id: genreIndie, name: "Indie"),
        Genre(id: genreElectronic, name: "Electronic"),
        Genre(id: genreHiphop, name: "Hip-Hop"),
        Genre(id: genreRnb, name: "R&B"),
        Genre(id: genreAlt, name: "Alt Pop")
    ]

    static let artists: [Artist] = [
        Artist(
            id: artistSpacey,
            name: "Spacey Jane",
            genreID: genreIndie,
            relatedArtistIDs: [artistPorter, artistFrank, artistPhoebe, artistSza],
            heroImageName: nil,
            accent: Color(red: 0.72, green: 0.58, blue: 0.95)
        ),
        Artist(
            id: artistPorter,
            name: "Porter Robinson",
            genreID: genreElectronic,
            relatedArtistIDs: [artistSpacey, artistSza],
            heroImageName: nil,
            accent: Color(red: 0.45, green: 0.82, blue: 0.62)
        ),
        Artist(
            id: artistKendrick,
            name: "Kendrick Lamar",
            genreID: genreHiphop,
            relatedArtistIDs: [artistSza, artistFrank],
            heroImageName: nil,
            accent: Color(red: 0.35, green: 0.35, blue: 0.38)
        ),
        Artist(
            id: artistFrank,
            name: "Frank Ocean",
            genreID: genreRnb,
            relatedArtistIDs: [artistSza, artistKendrick, artistPorter, artistUrban],
            heroImageName: nil,
            accent: Color(red: 0.98, green: 0.72, blue: 0.78)
        ),
        Artist(
            id: artistSza,
            name: "SZA",
            genreID: genreRnb,
            relatedArtistIDs: [artistFrank, artistPorter, artistKendrick, artistPhoebe],
            heroImageName: nil,
            accent: Color(red: 0.55, green: 0.78, blue: 0.95)
        ),
        Artist(
            id: artistPhoebe,
            name: "Phoebe Bridgers",
            genreID: genreIndie,
            relatedArtistIDs: [artistSpacey, artistAlt],
            heroImageName: nil,
            accent: Color(red: 0.82, green: 0.82, blue: 0.88)
        ),
        Artist(
            id: artistAlt,
            name: "Alt Pop Collective",
            genreID: genreAlt,
            relatedArtistIDs: [artistPhoebe, artistPorter],
            heroImageName: nil,
            accent: Color(red: 0.76, green: 0.62, blue: 0.98)
        ),
        Artist(
            id: artistUrban,
            name: "Vida Urbana",
            genreID: genreHiphop,
            relatedArtistIDs: [artistKendrick, artistSza],
            heroImageName: nil,
            accent: Color(red: 0.95, green: 0.55, blue: 0.45)
        )
    ]

    private static let corePosts: [MoodBoardPost] = [
        MoodBoardPost(
            id: postSpacey1,
            artistID: artistSpacey,
            title: "Where It Started",
            subtitle: nil,
            kind: .photo,
            aspect: .wide,
            imageSeed: "spacey-field",
            textBackground: nil,
            isArchived: false,
            hasLabel: true,
            source: .artist
        ),
        MoodBoardPost(
            id: postSpacey2,
            artistID: artistSpacey,
            title: "Behind Our New Album",
            subtitle: "Tap to read more",
            kind: .text,
            aspect: .tall,
            imageSeed: "spacey-blur",
            textBackground: Color(red: 0.55, green: 0.5, blue: 0.62),
            isArchived: false,
            hasLabel: false,
            source: .artist
        ),
        MoodBoardPost(
            id: postSpacey3,
            artistID: artistSpacey,
            title: "Watch Our Live Version Of Booster",
            subtitle: nil,
            kind: .video,
            aspect: .square,
            imageSeed: "spacey-live",
            textBackground: nil,
            isArchived: false,
            hasLabel: true,
            source: .relatedEcho
        ),
        MoodBoardPost(
            id: postSpacey4,
            artistID: artistSpacey,
            title: "Photo From The Sydney Show",
            subtitle: "OMG",
            kind: .photo,
            aspect: .banner,
            imageSeed: "spacey-crowd",
            textBackground: nil,
            isArchived: false,
            hasLabel: false,
            source: .fanCommunity
        ),
        MoodBoardPost(
            id: postPorter1,
            artistID: artistPorter,
            title: "Worlds energy, day one",
            subtitle: nil,
            kind: .photo,
            aspect: .square,
            imageSeed: "porter-green",
            textBackground: nil,
            isArchived: false,
            hasLabel: true,
            source: .artist
        ),
        MoodBoardPost(
            id: postPorter2,
            artistID: artistPorter,
            title: "Reference stack for Nurture visuals",
            subtitle: "Mood / texture",
            kind: .text,
            aspect: .wide,
            imageSeed: "porter-text",
            textBackground: Color(red: 0.85, green: 0.95, blue: 0.88),
            isArchived: true,
            hasLabel: true,
            source: .artist
        ),
        MoodBoardPost(
            id: postKendrick1,
            artistID: artistKendrick,
            title: "Studio polaroids",
            subtitle: nil,
            kind: .photo,
            aspect: .tall,
            imageSeed: "kendrick-bw",
            textBackground: nil,
            isArchived: false,
            hasLabel: false,
            source: .artist
        ),
        MoodBoardPost(
            id: postFrank1,
            artistID: artistFrank,
            title: "Frank Ocean's Music Is The Reason I Make Music.",
            subtitle: nil,
            kind: .text,
            aspect: .square,
            imageSeed: "frank-quote",
            textBackground: Color(red: 0.98, green: 0.78, blue: 0.84),
            isArchived: false,
            hasLabel: true,
            source: .fanCommunity
        ),
        MoodBoardPost(
            id: postSza1,
            artistID: artistSza,
            title: "Ocean dive board stills",
            subtitle: "single mood",
            kind: .photo,
            aspect: .wide,
            imageSeed: "sza-ocean",
            textBackground: nil,
            isArchived: false,
            hasLabel: true,
            source: .artist
        ),
        MoodBoardPost(
            id: postPhoebe1,
            artistID: artistPhoebe,
            title: "Pedal chain diary",
            subtitle: nil,
            kind: .photo,
            aspect: .tall,
            imageSeed: "phoebe-gear",
            textBackground: nil,
            isArchived: false,
            hasLabel: false,
            source: .relatedEcho
        ),
        MoodBoardPost(
            id: postAlt1,
            artistID: artistAlt,
            title: "Fan covers we loved this week",
            subtitle: "community board",
            kind: .video,
            aspect: .banner,
            imageSeed: "alt-covers",
            textBackground: nil,
            isArchived: false,
            hasLabel: true,
            source: .fanCommunity
        ),
        MoodBoardPost(
            id: postUrban1,
            artistID: artistUrban,
            title: "Street posters from the last tour",
            subtitle: nil,
            kind: .photo,
            aspect: .square,
            imageSeed: "urban-posters",
            textBackground: nil,
            isArchived: true,
            hasLabel: false,
            source: .artist
        )
    ]

    static let posts: [MoodBoardPost] = corePosts + PlaceholderMoodPosts.fillerPosts(
        artistIDs: artists.map(\.id),
        countPerArtist: 26,
        startingIndex: 10_000
    )
}
