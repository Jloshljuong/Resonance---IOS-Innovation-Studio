//
//  TwoColumnMasonryLayout.swift
//  resonance
//

import SwiftUI

struct TwoColumnMasonryLayout: Layout {
    var spacing: CGFloat = AppTheme.masonrySpacing

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        guard !subviews.isEmpty else { return .zero }
        let width = proposal.replacingUnspecifiedDimensions().width
        let colWidth = columnWidth(totalWidth: width)
        var columnHeights: [CGFloat] = [0, 0]
        for subview in subviews {
            let height = subview.sizeThatFits(ProposedViewSize(width: colWidth, height: nil)).height
            let column = columnHeights[0] <= columnHeights[1] ? 0 : 1
            columnHeights[column] += height + spacing
        }
        let maxHeight = max(columnHeights[0], columnHeights[1])
        return CGSize(width: width, height: max(0, maxHeight - spacing))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard !subviews.isEmpty else { return }
        let colWidth = columnWidth(totalWidth: bounds.width)
        var yOffset: [CGFloat] = [bounds.minY, bounds.minY]
        for subview in subviews {
            let size = subview.sizeThatFits(ProposedViewSize(width: colWidth, height: nil))
            let column = yOffset[0] <= yOffset[1] ? 0 : 1
            let x = bounds.minX + CGFloat(column) * (colWidth + spacing)
            let origin = CGPoint(x: x, y: yOffset[column])
            subview.place(at: origin, anchor: .topLeading, proposal: ProposedViewSize(width: colWidth, height: size.height))
            yOffset[column] += size.height + spacing
        }
    }

    private func columnWidth(totalWidth: CGFloat) -> CGFloat {
        max(0, (totalWidth - spacing) / 2)
    }
}
