//
//  SavourITC.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct SavourITC: View {
    let geometry: GeometryProxy
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Savor ITC’s Signature \nFlavours")
                .font(Font.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 32)))
                .fontWeight(.light)
                .multilineTextAlignment(.leading)
                .foregroundColor(Color.black)
                .padding(.leading)
                .padding(.trailing, geometry.size.width * 0.12)
            
            Text("Discover ITC’s iconic restaurants — where \ntimeless recipes, modern artistry, and award-\nwinning flavours come together for an \nexceptional dining experience.")
                .font(.system(size: min(geometry.size.width * 0.045, 18), weight: .light))
                .foregroundColor(Color.black.opacity(0.6))
                .multilineTextAlignment(.leading)
                .padding(.leading)
            
            Spacer(minLength: geometry.size.height * 0.020)

            HStack(spacing: 14) {
                Text("Know More")
                    .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.06, 22)))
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
            .padding(.leading)
            .padding(.trailing, geometry.size.width * 0.12)
        }
    }
}
