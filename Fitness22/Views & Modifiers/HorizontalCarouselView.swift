//
//  HorizontalCarouselView.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import SwiftUI

struct HorizontalCarouselView<Content: View, Item: Hashable>: View {
    let items: [Item]
    let content: (Item, Int) -> Content

    @State private var focusedItem: Int = 0
    @State private var itemSize: CGSize = .zero

    init(
        items: [Item],
        @ViewBuilder content: @escaping (Item, Int) -> Content
    ) {
        self.items = items
        self.content = content
    }

    var body: some View {
        GeometryReader { geometry in
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                        GeometryReader { itemGeometry in
                            let scale = calculateScale(
                                for: index,
                                itemGeometry: itemGeometry,
                                containerGeometry: geometry
                            )

                            content(item, index)
                                .readFrame { rect in
                                    guard itemSize == .zero else { return }
                                    itemSize = rect.size
                                }
                                .scaleEffect(scale)
                        }
                        .frame(width: itemSize.width > 0 ? itemSize.width : nil)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.viewAligned)
            .safeAreaPadding(.horizontal, itemSize.width > 0 ? (geometry.size.width - itemSize.width) / 2 : 0)
            .onScrollTargetVisibilityChange(idType: Int.self) { targetIDs in
                if let firstID = targetIDs.first {
                    focusedItem = firstID
                }
            }
        }
    }
}

// MARK: - Helper

private extension HorizontalCarouselView {
    func calculateScale(for _: Int, itemGeometry: GeometryProxy, containerGeometry: GeometryProxy) -> CGFloat {
        let containerGlobalCenter = containerGeometry.frame(in: .global).midX
        let itemCenter = itemGeometry.frame(in: .global).midX

        let distance = abs(itemCenter - containerGlobalCenter)
        let maxDistance = containerGeometry.size.width / 2

        let normalizedDistance = min(distance / maxDistance, 1.0)

        let minScale: CGFloat = 0.9
        let maxScale: CGFloat = 1.1

        return maxScale - (normalizedDistance * (maxScale - minScale))
    }
}
