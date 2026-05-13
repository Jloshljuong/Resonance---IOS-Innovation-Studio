//
//  ExplorerChrome.swift
//  resonance
//

import SwiftUI

struct ExplorerTopBar: View {
    @Binding var searchText: String
    var onMenu: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [AppTheme.lavender, AppTheme.lavenderDeep],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 40, height: 40)
                .overlay {
                    Image(systemName: "person.fill")
                        .foregroundStyle(.white)
                        .font(.footnote.weight(.semibold))
                }

            Button(action: onMenu) {
                Image(systemName: "line.3.horizontal")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(AppTheme.lavenderDeep)
                    .frame(width: 40, height: 40)
                    .background(AppTheme.lavenderMuted.opacity(0.55))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)

            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(AppTheme.lavenderDeep.opacity(0.75))
                TextField("Search your boards", text: $searchText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.searchCorner, style: .continuous))
        }
    }
}

struct BoardFilterChips: View {
    @Binding var selection: BoardFilter

    var body: some View {
        HStack(spacing: 10) {
            ForEach(BoardFilter.allCases) { filter in
                Button {
                    selection = filter
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: filter.systemImage)
                            .font(.caption.weight(.semibold))
                        Text(filter.rawValue)
                            .font(.subheadline.weight(.semibold))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        selection == filter
                            ? AppTheme.lavender
                            : AppTheme.lavenderMuted.opacity(0.65)
                    )
                    .foregroundStyle(selection == filter ? Color.white : AppTheme.lavenderDeep)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.chipCorner, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct GenreExploreStrip: View {
    let genres: [Genre]
    @Binding var selectedGenreID: UUID?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "All genres", active: selectedGenreID == nil) {
                    selectedGenreID = nil
                }
                ForEach(genres) { genre in
                    chip(title: genre.name, active: selectedGenreID == genre.id) {
                        selectedGenreID = genre.id
                    }
                }
            }
            .padding(.vertical, 2)
        }
    }

    private func chip(title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(active ? AppTheme.lavenderDeep.opacity(0.9) : Color(.secondarySystemGroupedBackground))
                .foregroundStyle(active ? Color.white : Color.primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}
