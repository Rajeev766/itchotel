//
//  RewardsGridView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 02/07/25.
//

import SwiftUI

struct BenefitsGridView: View {
    let benefits: [(image: String, text: String)] = [
        ("crown", "Earn Points on Every\nbooking with us"),
        ("candle", "Birthday &\nAnniversary Special"),
        ("door", "Enjoy complimentary\nroom upgrades"),
        ("deal1", "Exclusive Member-\nOnly Offers")
    ]

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height

            ZStack {
                Image("bg2")
                    .resizable()
                    .scaledToFill()
                    .frame(width: width, height: height)
                    .clipped()
                    .opacity(0.08)

                Color.itcYellow
                    .opacity(0.06)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: width * 0.04),
                        GridItem(.flexible(), spacing: width * 0.04)
                    ],
                ) {
                    ForEach(benefits, id: \.text) { item in
                        VStack(spacing: height * 0.02) {
                            Image(item.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: width * 0.1, height: width * 0.1)
                                .foregroundColor(.itcYellow)
                            
                                .padding()

                            Text(item.text)
                                .font(.system(size: min(width * 0.04, 16)))
                                .multilineTextAlignment(.center)
                                .foregroundColor(.black)
                        }
                    }
                }
                .padding(.horizontal, width * 0.06)
                .padding(.vertical, height * 0.08)
            }
        }
        .frame(height: 300)
    }
}
