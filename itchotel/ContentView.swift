//
//  ContentView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 30/06/25.
//

import SwiftUI
import AVKit
import UIKit

struct ContentView: View {
    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ScrollView(showsIndicators: false) {
                    VStack{
                        LoopingVideoView(videoName: "video", videoType: "mp4")
                            .ignoresSafeArea(.all, edges: .top)
                    }
                    .ignoresSafeArea(.all, edges: .top)
                    
                    .padding(.bottom, geometry.size.height * 0.06)
                    
                    VStack(alignment: .leading, spacing: geometry.size.height * 0.005) {
                        HStack(spacing: geometry.size.width * 0.02) {
                            
                            Image("itc3")
                                .resizable()
                                .scaledToFit()
                                .frame(width: geometry.size.width * 0.5, height: geometry.size.height * 0.06)
                                .padding(.horizontal)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        .padding(.horizontal, geometry.size.width * 0.05)
                        
                        Divider()
                            .background(Color.gray.opacity(0.6))
                            .foregroundColor(Color.clear)
                            .frame(height: 1)
                            .padding(.horizontal, geometry.size.width * 0.05)
                        
                        Spacer(minLength: geometry.size.height * 0.4)
                        
                        Text("Discover the Finest \nin World-Class \nHospitality")
                            .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 36)))
                            .lineLimit(3)
                            .multilineTextAlignment(.center)
                            .fontWeight(.bold)
                            .padding(.horizontal, geometry.size.width * 0.1)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: .infinity, alignment: .center)
                        
                        Spacer(minLength: geometry.size.height * 0.05)
                        
                        BookBox()
                    }
                    
                    Spacer(minLength: geometry.size.height * 0.12)
                    
                    VStack {
                        Spacer(minLength: geometry.size.height * 0.14)
                        
                        CraftingTime(geometry: geometry, totalItems: 3)
                        
                        Spacer(minLength: geometry.size.height * 0.05)
                        
                        LuxSoul(geometry: geometry)
                        
                        Spacer(minLength: geometry.size.height * 0.01)
                        
                        Unlock(geometry: geometry, totalItems: 3)
                        
                        Spacer(minLength: geometry.size.height * 0.08)
                        
                        WhereLux(geometry: geometry, totalItems: 4)
                        
                        Spacer(minLength: geometry.size.height * 0.1)
                        
                        SavourITC(geometry: geometry)
                        
                        Spacer(minLength: geometry.size.height * 0.08)
                        
                        VStack {
                            LoopingVideoView(videoName: "video2", videoType: "mp4")
                                .frame(height: geometry.size.height * 0.25)
                            
                            Spacer(minLength: geometry.size.height * 0.6)
                            
                            Text("Food Brands by ITC Hotels")
                                .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.06, 22)))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.trailing, geometry.size.width * 0.25)
                            
                            LogoScrollLoopView()
                                .padding(.top)
                        }
                        .background(Color.black)
                        .clipped()
                        
                        Spacer(minLength: geometry.size.height * 0.1)
                        
                        Pool(geometry: geometry)
                        
                        Spacer(minLength: geometry.size.height * 0.08)
                        
                        BenefitsGridView()
                        
                        Spacer(minLength: geometry.size.height * 0.1)
                        
                        Timeless(geometry: geometry)
                        
                        Spacer(minLength: geometry.size.height * 0.08)
                        
                        Discover(geometry: geometry, totalItems: 2)
                        
                        Spacer(minLength: geometry.size.height * 0.1)
                        
                        WellnessCard(geometry: geometry, totalItems: 2)
                        
                        Spacer(minLength: geometry.size.height * 0.08)
                        
                        VStack {
                            Image("itchotels")
                                .resizable()
                                .scaledToFit()
                                .frame(width: geometry.size.width * 0.9)
                        }
                    }
                }
                .padding(.bottom, -20)
            }
            .ignoresSafeArea(.all, edges: [.top, .bottom])
        }
        CustomTabBarView()
            .background(Color.black)
            .offset(y: max(scrollOffset, 0))
            .animation(.spring(), value: scrollOffset)
            .zIndex(1)
            .ignoresSafeArea(.all, edges: .bottom)
    }
}

#if DEBUG
#Preview {
    ContentView()
}
#endif

extension Color {
    static let itcYellow = Color(red: 229/255, green: 153/255, blue: 11/255)
    static let customBlue = Color(red: 0/255, green: 46/255, blue: 110/255)
    
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255
        
        self.init(red: r, green: g, blue: b)
    }
}
