//
//  LuxSoul.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct LuxSoul: View {
    let geometry: GeometryProxy

    var body: some View {
        VStack {
            Image("luxury")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: geometry.size.width * 1, height: geometry.size.height * 0.25)
                .foregroundColor(.itcYellow)
                .clipped()

            Spacer(minLength: geometry.size.height * 0.005)

            Image("design3")
                .resizable()
                .scaledToFit()
                .frame(height: geometry.size.height * 0.12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .clipped()
                .ignoresSafeArea(edges: [.leading, .top])

            Spacer(minLength: geometry.size.height * 0.03)

            Text("Luxury with a Soul.\n Heritage at Heart.")
                .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 32)))
                .fontWeight(.light)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)

            Spacer(minLength: geometry.size.height * 0.03)

            Text("ITC Hotels blends timeless Indian hospitality \nwith modern luxury and sustainable practices. \nGuided by our philosophy of Responsible \nLuxury, we offer exceptional stays & iconic \n venues.")
                .font(.system(size: min(geometry.size.width * 0.045, 18), weight: .light))
                .foregroundColor(Color.black.opacity(0.6))
                .multilineTextAlignment(.center)
                .padding(.horizontal, geometry.size.width * 0.04)

            Spacer(minLength: geometry.size.height * 0.1)

            Button(action: {
                print("Know About Us clicked")
            }) {
                HStack {
                    Text("Know About Us")
                        .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.055, 22)))
                        .fontWeight(.light)
                        .foregroundColor(.black)

                    Spacer()

                    Image(systemName: "arrow.forward")
                        .font(.system(size: geometry.size.width * 0.05))
                        .foregroundColor(.black)
                }
                .padding(.vertical, geometry.size.height * 0.03)
                .padding(.horizontal, geometry.size.width * 0.06)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [Color(hex: "#FFB836"), Color(hex: "#DF9100")]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            }
            .padding(.horizontal, geometry.size.width * 0.06)

            Image("design4")
                .resizable()
                .scaledToFit()
                .frame(height: geometry.size.height * 0.12)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .clipped()
                .ignoresSafeArea(edges: [.leading, .top])
        }
        .background(Color.itcYellow.opacity(0.1))
        .padding(.bottom, -8)

    }
}
