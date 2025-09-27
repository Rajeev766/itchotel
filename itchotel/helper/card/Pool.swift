//
//  Pool.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct Pool: View {
    let geometry: GeometryProxy
    
    var body: some View {
        Image("pool2")
            .resizable()
            .frame(alignment: .center)
            .frame(height: 360)
            .padding(.all, 20)
        
        Spacer(minLength: 60)
        
        Text("Loyalty Program-One \nMembership")
            .font(Font.custom("TiemposHeadline-Regular", size: 32))
            .multilineTextAlignment(.leading)
            .fontWeight(.light)
            .foregroundColor(Color.black)
            .padding(.trailing, geometry.size.width * 0.2)
        
        Spacer(minLength: 20)
        
        Text("Step into a world of refined hospitality with ITC Hotels, where luxurious stays, curated cuisine, cultural richness, and holistic wellness come together to create authentically Indian experiences.")
            .font(.system(size: 18, weight: .light))
            .foregroundColor(Color.black.opacity(0.6))
            .multilineTextAlignment(.leading)
            .padding(.leading, 16)
            .padding(.trailing, 26)
        
        Spacer(minLength: 40)
        
        Button(action: {
            print("Join Now clicked")
        }) {
            HStack {
                Text("Join Now")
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
    }
}
