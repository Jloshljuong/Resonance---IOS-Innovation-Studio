//
//  MasonryMetrics.swift
//  resonance
//

import CoreGraphics

enum MasonryMetrics {
    static func columnWidth(totalWidth: CGFloat, horizontalPadding: CGFloat, spacing: CGFloat) -> CGFloat {
        let inner = totalWidth - horizontalPadding
        return max(0, (inner - spacing) / 2)
    }

    static func totalHeight(
        posts: [MoodBoardPost],
        columnWidth: CGFloat,
        spacing: CGFloat,
        minCardHeight: CGFloat = 120
    ) -> CGFloat {
        guard !posts.isEmpty else { return 0 }
        var columnHeights: [CGFloat] = [0, 0]
        for post in posts {
            let cardHeight = max(minCardHeight, columnWidth * post.aspect.unitHeight)
            let column = columnHeights[0] <= columnHeights[1] ? 0 : 1
            columnHeights[column] += cardHeight + spacing
        }
        return max(0, max(columnHeights[0], columnHeights[1]) - spacing)
    }
}
