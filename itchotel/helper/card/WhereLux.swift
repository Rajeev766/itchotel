//
//  WhereLux.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct WhereLux: View {
    let geometry: GeometryProxy
    let totalItems: Int

    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: geometry.size.height * 0.04) {
            Text("Where Luxury Meets \nHeritage")
                .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 32)))
                .fontWeight(.light)
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
                .padding(.trailing, geometry.size.width * 0.2)
                .padding(.leading, geometry.size.width * 0.06)

            Text("Experience refined Indian hospitality with ITC \nHotels, where luxury, culture, cuisine, and \nwellness come together seamlessly.")
                .font(.system(size: min(geometry.size.width * 0.045, 18), weight: .light))
                .foregroundColor(.black.opacity(0.6))
                .multilineTextAlignment(.leading)
                .padding(.horizontal, geometry.size.width * 0.06)

            HStack(spacing: 8) {
                Text("Know More")
                    .font(.custom("TiemposHeadline-Regular", size: 22))
                    .fontWeight(.light)
                    .foregroundColor(.black)

                Button(action: {
                    print("Know more clicked")
                }) {
                    Image(systemName: "arrow.forward")
                        .font(.system(size: 20))
                        .foregroundColor(.black)
                        .frame(width: 44, height: 44)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color(hex: "#FFB836"), Color(hex: "#DF9100")]),
                                startPoint: UnitPoint(x: 0.25, y: 0.0),
                                endPoint: UnitPoint(x: 1.0, y: 0.75)
                            )
                        )
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, geometry.size.width * 0.06)

            // MARK: - Scroll Section
            let spacing = geometry.size.width * 0.04
            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: spacing) {
                        ForEach(Array(wellnessCards.enumerated()), id: \.offset) { index, card in
                            WellnessCardView(
                                geometry: geometry,
                                imageName: card.image,
                                title: card.title,
                                description: card.description,
                                indicatorProgress: card.progress,
                            )
                            .frame(width: geometry.size.width * 0.65)
                            .padding(.leading, index == 0 ? geometry.size.width * 0.06 : 0)
                            .id(index)
                        }
                    }
                    .gesture(
                        DragGesture()
                            .updating($dragOffset, body: { value, state, _ in
                                state = value.translation.width
                            })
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

            // MARK: - Progress Bar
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
    }
}
