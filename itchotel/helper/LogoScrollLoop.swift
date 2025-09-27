//
//  BrandsScrollView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 02/07/25.
//

import SwiftUI

struct LogoScrollLoopView: View {
    @State private var offset: CGFloat = 0
    @State private var timer = Timer.publish(every: 0.02, on: .main, in: .common).autoconnect()

    let imageWidth: CGFloat = 800
    let scrollSpeed: CGFloat = 1

    var body: some View {
        GeometryReader { geometry in
            let _totalWidth = imageWidth * 2

            HStack(spacing: 0) {
                Image("logoscroll")
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageWidth, height: 120)
                    .clipped()

                Image("logoscroll")
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageWidth, height: 120)
                    .clipped()
            }
            .offset(x: offset)
            .onReceive(timer) { _ in
                withAnimation(.linear(duration: 0.02)) {
                    offset -= scrollSpeed
                    if abs(offset) >= imageWidth {
                        offset = 0
                    }
                }
            }
        }
        .frame(height: 120)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 2, style: .continuous))
    }
}
