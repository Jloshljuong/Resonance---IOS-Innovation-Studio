//
//  TasteOnboardingView.swift
//  resonance
//

import SwiftUI

struct TasteOnboardingView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Exploration first")
                        .font(.largeTitle.weight(.bold))
                    Text("Pick a few artists you already love. Resonance weaves their mood boards together with similar voices, genres, and scenes so discovery stays wide, warm, and connected.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                    Text("Select at least two artists")
                        .font(.subheadline.weight(.semibold))
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
                        ForEach(viewModel.artists) { artist in
                            Button {
                                viewModel.toggleArtistSelection(artist.id)
                            } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .fill(artist.accent.opacity(0.55))
                                        .frame(height: 96)
                                        .overlay {
                                            Image(systemName: "waveform")
                                                .font(.title2)
                                                .foregroundStyle(.white.opacity(0.9))
                                        }
                                    Text(artist.name)
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundStyle(.primary)
                                    Text(viewModel.genreByID[artist.genreID]?.name ?? "")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(.secondarySystemGroupedBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                                        .stroke(
                                            viewModel.selectedArtistIDs.contains(artist.id)
                                                ? AppTheme.lavender
                                                : Color.clear,
                                            lineWidth: 3
                                        )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .safeAreaInset(edge: .bottom) {
                VStack(spacing: 10) {
                    Button(action: viewModel.finishOnboarding) {
                        Text("Weave my web")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                viewModel.selectedArtistIDs.count >= 2
                                    ? AppTheme.lavender
                                    : Color.gray.opacity(0.35)
                            )
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                    }
                    .disabled(viewModel.selectedArtistIDs.count < 2)
                    Text("You can tune this later from the menu.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.ultraThinMaterial)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
