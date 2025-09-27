//
//  Unlock.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct Unlock: View {
    let geometry: GeometryProxy
    let totalItems: Int
    
    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0
    
    var body: some View {
        VStack(spacing: geometry.size.height * 0.05) {
            Image("dest")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: geometry.size.width, height: geometry.size.height * 0.32)
                .clipped()
                .foregroundColor(.itcYellow)
                .padding(.bottom, 40)
            
            Text("Unlock Exclusive Offers \nfor Your Memorable \nStay")
                .font(Font.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 32)))
                .fontWeight(.light)
                .multilineTextAlignment(.leading)
                .foregroundColor(.black)
                .padding(.leading, 20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 20)
            
            let cardWidth = geometry.size.width * 0.75
            let spacing = geometry.size.width * 0.04
            let totalSpacing = spacing * CGFloat(totalItems - 1)
            let _scrollWidth = (cardWidth * CGFloat(totalItems)) + totalSpacing
            
            ScrollViewReader{ proxy in
                ScrollView(.horizontal, showsIndicators: true) {
                    HStack(spacing: geometry.size.width * 0.04) {
                        ForEach(cardData.indices, id: \.self) { index in
                            let card = cardData[index]
                            
                            ZStack(alignment: .bottomLeading) {
                                Image(card.imageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: geometry.size.width * 0.65, height: geometry.size.height * 0.5)
                                    .clipped()
                                
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.6)]),
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                                .frame(height: geometry.size.height * 0.18)
                                .frame(maxHeight: .infinity, alignment: .bottom)
                                
                                VStack(alignment: .leading, spacing: geometry.size.height * 0.006) {
                                    Text(card.tag.uppercased())
                                        .font(.system(size: geometry.size.width * 0.035))
                                        .foregroundColor(.itcYellow)
                                        .bold()
                                    
                                    Rectangle()
                                        .fill(Color.white.opacity(0.6))
                                        .frame(height: 0.8)
                                    
                                    Spacer()
                                        .frame(height: geometry.size.height * 0.02)
                                    
                                    Text(card.title)
                                        .font(.custom("TiemposHeadline-Regular", size: geometry.size.width * 0.055))
                                        .fontWeight(.light)
                                        .foregroundColor(.white)
                                    
                                    Text(card.subtitle)
                                        .font(.system(size: geometry.size.width * 0.035))
                                        .foregroundColor(.white.opacity(0.8))
                                }
                                .padding()
                            }
                            .background(Color.white)
                            .id(index)
                            .frame(width: geometry.size.width * 0.65, height: geometry.size.height * 0.4)
                            .background(Color.white)
                            .padding(.leading, index == 0 ? geometry.size.width * 0.05 : 0)
                        }
                    }
                    .padding(.horizontal)
                    .contentShape(Rectangle())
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
                    Spacer(minLength: geometry.size.height * 0.06)
                }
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
        .padding([.leading, .trailing], geometry.size.width * 0.02)
        Spacer(minLength: geometry.size.height * 0.04)
    }
}

let cardData: [CardItem] = [
    CardItem(
        imageName: "pool",
        tag: "Exclusive",
        title: "Short Break",
        subtitle: "Discover exciting destinations & experience a leisurely getaway."
    ),
    CardItem(
        imageName: "limited",
        tag: "Limited",
        title: "All-in Getaway",
        subtitle: "Get all the pampering you deserve with our all inclusive package."
    ),
    CardItem(
        imageName: "sea",
        tag: "Event",
        title: "Suite Memories",
        subtitle: "Redefined suite luxury awaits with exclusive limited-time savings."
    )
]

struct CardItem: Identifiable {
    let id = UUID()
    let imageName: String
    let tag: String
    let title: String
    let subtitle: String
}
