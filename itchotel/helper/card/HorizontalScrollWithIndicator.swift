//
//  HorizontalScrollWithIndicator.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct HorizontalScrollWithIndicator<Content: View>: View {
    let content: () -> Content
    @State private var offset: CGFloat = 0
    let itemWidth: CGFloat
    let itemCount: Int
    let spacing: CGFloat

    init(itemWidth: CGFloat, itemCount: Int, spacing: CGFloat = 10, @ViewBuilder content: @escaping () -> Content) {
        self.itemWidth = itemWidth
        self.itemCount = itemCount
        self.spacing = spacing
        self.content = content
    }

    var body: some View {
        VStack(spacing: 12) {
            GeometryReader { geo in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: spacing) {
                        content()
                    }
                    .background(
                        GeometryReader { scrollGeo in
                            let minX = -scrollGeo.frame(in: .named("scroll")).minX
                            DispatchQueue.main.async {
                                self.offset = minX
                            }
                            return Color.clear
                        }
                    )
                    .padding(.horizontal)
                }
                .coordinateSpace(name: "scroll")
            }
            .frame(height: itemWidth * 0.8 + 80)

            GeometryReader { geo in
                let totalWidth = (itemWidth + spacing) * CGFloat(itemCount) - spacing
                let visibleWidth = geo.size.width
                let progress = min(1, visibleWidth / totalWidth)
                let offsetRatio = min(1, offset / max(totalWidth - visibleWidth, 1))

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 4)

                    Capsule()
                        .fill(Color.itcYellow)
                        .frame(width: visibleWidth * progress, height: 4)
                        .offset(x: (visibleWidth - visibleWidth * progress) * offsetRatio)
                }
            }
            .frame(height: 4)
            .padding(.horizontal)
        }
    }
}
