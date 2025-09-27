//
//  Timeless.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct Timeless: View {
    let geometry: GeometryProxy
    
    var body: some View {
        Text("Timeless Venues for \nUnforgettable Moments")
            .font(Font.custom("TiemposHeadline-Regular", size: 32))
            .multilineTextAlignment(.leading)
            .fontWeight(.light)
            .foregroundColor(Color.black)
            .padding(.trailing, geometry.size.width * 0.16)
            .padding(.leading, 20)
        
        Spacer(minLength: 20)
        
        Image("wed2")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(alignment: .center)
            .frame(width: 320, height: 260)
            .padding(.all, 20)
            .clipped()
        
        Spacer(minLength: 30)
        
        Text("From lavish weddings to impactful \nmeetings, ITC Hotels offers elegant \nvenues, bespoke services, and \nflawless hospitality—crafting events \nthat are truly unforgettable.")
            .font(.system(size: 24, weight: .light))
            .foregroundColor(Color.black.opacity(0.6))
            .multilineTextAlignment(.leading)
            .padding(.trailing, 14)
            .padding(.leading, 20)
        
        Spacer(minLength: 40)
        
        VStack(alignment: .leading, spacing: 20) {
            ForEach(highlights, id: \.self) { line in
                HStack(alignment: .top, spacing: 12) {
                    Image("diamond")
                        .resizable()
                        .renderingMode(.template)
                        .foregroundColor(.itcYellow)
                        .frame(width: 20, height: 20)
                        .padding(.top, 2)
                    
                    Text(line)
                        .font(.system(size: 18))
                        .foregroundColor(.gray)
                }
            }
            
            Spacer().frame(height: 20)
        }
        
        Button(action: {
            print("Know more clicked")
        }) {
            HStack {
                Text("Know More")
                    .font(.custom("TiemposHeadline-Regular", size: 22))
                    .fontWeight(.light)
                    .foregroundColor(.black)
                
                Spacer()
                
                Image(systemName: "arrow.forward")
                    .font(.system(size: 20))
                    .foregroundColor(.black)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 24)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "#FFB836"), Color(hex: "#DF9100")]),
                    startPoint: UnitPoint(x: 0.25, y: 0.0),
                    endPoint: UnitPoint(x: 1.0, y: 0.75)
                )
            )
        }
        .padding()
        .padding([.leading, .trailing], 20)
    }
}

let highlights: [String] = [
        "Grand spaces for weddings, celebrations,\nand conferences",
        "Bespoke menus curated by master chefs",
        "Seamless planning with dedicated event specialists"
    ]

