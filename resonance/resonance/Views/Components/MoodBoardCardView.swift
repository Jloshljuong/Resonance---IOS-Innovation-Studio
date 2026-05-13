//
//  MoodBoardCardView.swift
//  resonance
//

import SwiftUI

struct MoodBoardCardView: View {
    let post: MoodBoardPost
    let artist: Artist
    let columnWidth: CGFloat
    let isSaved: Bool
    let onToggleSave: () -> Void

    private var cardHeight: CGFloat {
        max(120, columnWidth * post.aspect.unitHeight)
    }

    var body: some View {
        Group {
            if post.kind == .text {
                textCard
            } else {
                mediaCard
            }
        }
        .frame(width: columnWidth, height: cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardCorner, style: .continuous))
        .shadow(color: Color.black.opacity(0.08), radius: 10, y: 6)
        .overlay(alignment: .bottomTrailing) {
            Button(action: onToggleSave) {
                ZStack {
                    Circle()
                        .fill(AppTheme.lavender)
                        .frame(width: 32, height: 32)
                    Image(systemName: "star.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                }
                .opacity(isSaved ? 1 : 0.55)
            }
            .buttonStyle(.plain)
            .padding(10)
        }
    }

    private var textCard: some View {
        ZStack {
            if let bg = post.textBackground {
                bg
            } else {
                artist.accent.opacity(0.45)
            }
            Text(post.title)
                .font(.callout.weight(.semibold))
                .foregroundStyle(Color(red: 0.2, green: 0.16, blue: 0.24))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 14)
        }
    }

    private var mediaCard: some View {
        ZStack(alignment: .bottomLeading) {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    artist.accent.opacity(0.5)
                default:
                    artist.accent.opacity(0.35)
                        .overlay { ProgressView().tint(.white) }
                }
            }
            .frame(width: columnWidth, height: cardHeight)
            .clipped()

            LinearGradient(
                colors: [.black.opacity(0.55), .black.opacity(0.02)],
                startPoint: .bottom,
                endPoint: .top
            )
            .frame(height: cardHeight * 0.55)
            .frame(maxHeight: .infinity, alignment: .bottom)

            VStack(alignment: .leading, spacing: 6) {
                Spacer(minLength: 0)
                Text(post.title)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.white)
                if let subtitle = post.subtitle {
                    Text(subtitle)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.9))
                }
                HStack(spacing: 8) {
                    Label(artist.name, systemImage: "person.crop.circle")
                        .font(.caption2.weight(.medium))
                        .labelStyle(.titleAndIcon)
                    if post.source != .artist {
                        Text(sourceTag)
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(.ultraThinMaterial)
                            .clipShape(Capsule())
                    }
                }
                .foregroundStyle(.white.opacity(0.95))
            }
            .padding(12)

            if post.kind == .video {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 42))
                    .foregroundStyle(.white)
                    .shadow(radius: 4)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    private var sourceTag: String {
        switch post.source {
        case .artist: return "Artist"
        case .relatedEcho: return "Similar"
        case .fanCommunity: return "Community"
        }
    }

    private var imageURL: URL {
        let w = Int(max(120, columnWidth * 2))
        let h = Int(max(120, cardHeight * 2))
        return ImageURLBuilder.picsum(seed: post.imageSeed, width: w, height: h)
    }
}
