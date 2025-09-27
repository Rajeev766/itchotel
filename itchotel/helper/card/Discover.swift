//
//  Discover.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 09/07/25.
//

import SwiftUI

struct Discover: View {
    let geometry: GeometryProxy
    let totalItems: Int

    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Discover ITC’s Premier \nProperties in India")
                .font(Font.custom("TiemposHeadline-Regular", size: 32))
                .multilineTextAlignment(.leading)
                .fontWeight(.light)
                .foregroundColor(Color.black)
                .padding(.trailing, geometry.size.width * 0.16)
                .padding(.leading, 20)
            
            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(0..<totalItems, id: \.self) { index in
                            HotelCardView(
                                imageName: index == 0 ? "grandbharat" : "maurya",
                                title: index == 0 ? "ITC Grand Bharat" : "ITC Maurya",
                                description: index == 0
                                    ? "ITC Grand Bharat features an \nexquisite tennis court designed for \nplayers of all skill levels. Nestled \namidst vibrant gardens, this modern \nfacility fosters a spirit of energy and \ncamaraderie."
                                    : "A symbol of hospitality and \ngrandeur in Delhi, ITC Maurya boasts \niconic architecture and world-class \ndining that celebrates the rich \nlegacy of India."
                            )
                            .frame(width: geometry.size.width * 0.75)
                            .id(index)
                            .padding(.leading, index == 0 ? geometry.size.width * 0.06 : 0)
                        }
                    }
                    .gesture(
                        DragGesture()
                            .updating($dragOffset) { value, state, _ in
                                state = value.translation.width
                            }
                            .onEnded { value in
                                let threshold: CGFloat = 50
                                if value.translation.width < -threshold && currentIndex < totalItems - 1 {
                                    currentIndex += 1
                                } else if value.translation.width > threshold && currentIndex > 0 {
                                    currentIndex -= 1
                                }
                                withAnimation {
                                    proxy.scrollTo(currentIndex, anchor: .leading)
                                }
                            }
                    )
                }
            }

            ProgressBarIndicator(
                progress: CGFloat(currentIndex) / CGFloat(max(totalItems - 1, 1)),
                width: geometry.size.width * 0.88,
                height: 2,
                activeColor: .itcYellow,
                inactiveColor: Color.black.opacity(0.2)
            )
            .padding(.top, geometry.size.height * 0.04)
            .padding(.horizontal, geometry.size.width * 0.06)
        }
        .frame(height: 700)
    }
}
