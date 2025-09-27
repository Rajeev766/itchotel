//
//  WellnessCard.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct WellnessCard: View {
    let geometry: GeometryProxy
    let totalItems: Int

    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Stories of Luxury, \nCulture & Conscious \nLiving")
                .font(Font.custom("TiemposHeadline-Regular", size: 32))
                .multilineTextAlignment(.leading)
                .fontWeight(.light)
                .foregroundColor(Color.black)
                .padding(.trailing, 60)
                .padding(.leading, 20)

            Spacer(minLength: 20)
            
            let cardWidth = geometry.size.width * 0.75
            let spacing: CGFloat = 16

            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: spacing) {
                        ForEach(0..<totalItems, id: \.self) { index in
                            WellnessHighlightCardView(
                                imageName: index == 0 ? "wellness1" : "grandbharat1",
                                title: index == 0
                                    ? "Mindful Stays: Detox, De-\nStress, and Rejuvenate at \nITC Hotels"
                                    : "Sustainable Travel in Style: \nITC’s Eco-Conscious \nPhilosophy"
                            )
                            .frame(width: cardWidth)
                            .id(index)
                            .padding(.leading, index == 0 ? geometry.size.width * 0.06 : 0)
                        }
                    }
                    .padding(.trailing, geometry.size.width * 0.06)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                let offset = value.translation.width
                                let threshold = cardWidth / 2

                                if offset < -threshold && currentIndex < totalItems - 1 {
                                    currentIndex += 1
                                } else if offset > threshold && currentIndex > 0 {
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
    }
}
struct WellnessCardData {
    let image: String
    let title: String
    let description: String
    let progress: CGFloat
}

let wellnessCards: [WellnessCardData] = [
    WellnessCardData(image: "spa", title: "Serenity Spa & Wellness", description: "Rejuvenate at ITC Hotels’ wellness \nretreats, where ancient traditions \nmeet modern therapies for holistic \nrelaxation and balance.", progress: 200),
    WellnessCardData(image: "luxac", title: "Luxury Accommodations", description: "Experience luxury accommodation at \nITC Hotels with elegant design, \npersonalized service, and comfort for \nbusiness and leisure travelers.", progress: 150),
    WellnessCardData(image: "staycation", title: "Staycation Packages", description: "Rediscover luxury nearby with ITC \nstaycations featuring dining, spa, \ncurated experiences, and \npersonalized service throughout.", progress: 180),
    WellnessCardData(image: "gour", title: "Gourmet Dining", description: "Savor gourmet dining at ITC Hotels, \nwhere master chefs blend tradition, \ninnovation, & premium ingredients \nperfectly.", progress: 220)
]
