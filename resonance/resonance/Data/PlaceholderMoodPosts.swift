//
//  PlaceholderMoodPosts.swift
//  resonance
//

import SwiftUI

enum PlaceholderMoodPosts {
    private static let titles: [String] = [
        "Late-night studio polaroids",
        "Moodboard: neon rain",
        "Sketches from the tour bus",
        "Reference still from a film we love",
        "Palette check — warm vs cool",
        "Backstage hallway, no filter",
        "Lyric fragment that stuck",
        "Outtake from the photoshoot",
        "Crowd energy, Melbourne",
        "Inspiration stack: textures",
        "Analog tape labels",
        "Setlist doodle v3",
        "Sunset from the fire escape",
        "Collage cuttings, week 12",
        "Studio dog, very important",
        "Lighting test, blue gel",
        "Poster wall in the green room",
        "Field recording: ocean",
        "Mood: soft focus memories",
        "Grainy 35mm contact sheet",
        "In-ear mix notes",
        "Pedalboard close-up",
        "Vinyl finds from last month",
        "Handwritten chorus idea",
        "Dim sum after the session",
        "Airport sunrise, again",
        "Jam space corner detail",
        "Fan art we loved this week",
        "B-side energy check",
        "Reference: brutalist concrete",
        "Lo-fi texture pass",
        "Candlelit rehearsal snap",
        "Sticker collection update",
        "Tour laminate archive",
        "Mood: chrome and mist",
        "Pre-show mirror selfie",
        "Lyric board snapshot",
        "Synth preset screenshot",
        "Coffee shop writing nook",
        "Rain on the venue roof",
        "Soundcheck iPhone clip",
        "Merch sample swatches",
        "Playlist cover experiments",
        "Night drive, city lights",
        "Green room whiteboard",
        "Acoustic run-through still",
        "Throwback press clipping",
        "Mood: pastel static",
        "Recording chain diagram",
        "Festival grounds, golden hour",
        "Quiet moment before doors"
    ]

    private static let subtitles: [String?] = [
        "placeholder",
        "tap to imagine the story",
        "from the archive",
        "scene study",
        "mood only",
        "rough cut",
        "for fans",
        "behind the work",
        "texture pass",
        "late upload",
        "draft",
        "reference",
        "B-roll vibes",
        nil,
        nil,
        nil
    ]

    private static let textSwatches: [Color] = [
        Color(red: 0.95, green: 0.88, blue: 0.98),
        Color(red: 0.88, green: 0.93, blue: 0.98),
        Color(red: 0.98, green: 0.90, blue: 0.86),
        Color(red: 0.90, green: 0.96, blue: 0.91),
        Color(red: 0.93, green: 0.92, blue: 0.99),
        Color(red: 0.96, green: 0.84, blue: 0.90)
    ]

    private static let aspects: [CardAspect] = [.square, .tall, .wide, .banner]

    /// Deterministic filler posts so layout stays stable between launches.
    static func fillerPosts(artistIDs: [UUID], countPerArtist: Int, startingIndex: Int) -> [MoodBoardPost] {
        var result: [MoodBoardPost] = []
        var serial = startingIndex
        for artistID in artistIDs {
            let salt = abs(artistID.uuidString.hashValue)
            for i in 0..<countPerArtist {
                serial += 1
                let id = fillerUUID(linear: serial)
                let titlePick = titles[(i * 13 + salt) % titles.count]
                let subtitlePick = subtitles[(i * 7 + salt) % subtitles.count]
                let aspect = aspects[(i + salt) % aspects.count]
                let kindRoll = (i * 5 + salt) % 10
                let kind: MoodMediaKind
                if kindRoll == 0 {
                    kind = .text
                } else if kindRoll == 1 {
                    kind = .video
                } else {
                    kind = .photo
                }
                let textBackground: Color? = kind == .text ? textSwatches[(i + salt) % textSwatches.count] : nil
                let imageSeed = "fill-\(artistID.uuidString.prefix(8))-\(i)-\(serial)"
                let archived = (i + salt) % 17 == 0
                let labeled = (i + salt) % 11 == 0
                let sourceRoll = (i * 3 + salt) % 10
                let source: PostSource
                switch sourceRoll {
                case 0, 1: source = .fanCommunity
                case 2: source = .relatedEcho
                default: source = .artist
                }
                result.append(
                    MoodBoardPost(
                        id: id,
                        artistID: artistID,
                        title: titlePick,
                        subtitle: subtitlePick,
                        kind: kind,
                        aspect: aspect,
                        imageSeed: imageSeed,
                        textBackground: textBackground,
                        isArchived: archived,
                        hasLabel: labeled,
                        source: source
                    )
                )
            }
        }
        return result
    }

    private static func fillerUUID(linear: Int) -> UUID {
        let suffix = UInt32(clamping: linear)
        return UUID(uuidString: String(format: "D004F000-0004-4004-8004-%012x", suffix))!
    }
}
