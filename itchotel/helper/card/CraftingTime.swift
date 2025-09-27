//
//  CraftingTime.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct CraftingTime: View {
    let geometry: GeometryProxy
    let totalItems: Int
    
    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Crafting Timeless \nHospitality Experiences")
                .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 32)))
                .foregroundColor(.black)
                .fontWeight(.light)
                .multilineTextAlignment(.leading)
                .padding(.trailing, geometry.size.width * 0.1)
                .padding(.leading, geometry.size.width * 0.06)
            
            Spacer(minLength: geometry.size.height * 0.015)
            
            Text("Crafted with timeless elegance and modern \nluxury, every stay, meal, and celebration is an \nunforgettable experience.")
                .font(.system(size: min(geometry.size.width * 0.045, 16), weight: .light))
                .foregroundColor(Color.black.opacity(0.6))
                .multilineTextAlignment(.leading)
                .padding(.horizontal, geometry.size.width * 0.06)
            
            Spacer(minLength: geometry.size.height * 0.06)
            
            let cardWidth = geometry.size.width * 0.75
            let spacing = geometry.size.width * 0.04
            let totalSpacing = spacing * CGFloat(totalItems - 1)
            let _scrollWidth = (cardWidth * CGFloat(totalItems)) + totalSpacing
            
            ScrollViewReader{ proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: geometry.size.width * 0.04) {
                        ForEach(0..<3, id: \.self) { index in
                            VStack(alignment: .leading, spacing: 0) {
                                Image(index == 0 ? "accom" : index == 1 ? "restro" : "wed")
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: geometry.size.width * 0.75, height: geometry.size.height * 0.35)
                                    .clipped()
                                
                                HStack {
                                    Text(index == 0 ? "Accommodation" : index == 1 ? "Restaurant Reservation" : "Meeting & Wedding")
                                        .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.05, 20)))
                                        .fontWeight(.light)
                                        .foregroundColor(.black)
                                    
                                    Spacer()
                                    
                                    Image("arrowy")
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: geometry.size.width * 0.045, height: geometry.size.height * 0.015)
                                        .clipped()
                                }
                                .padding(.top, geometry.size.height * 0.02)
                            }
                            .padding(.leading, 10)
                            .background(Color.white)
                            .id(index)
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
                    Spacer(minLength: geometry.size.height * 0.04)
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
            .padding(.leading, geometry.size.width * 0.06)
            
            Spacer(minLength: geometry.size.height * 0.06)
        }
    }
}
