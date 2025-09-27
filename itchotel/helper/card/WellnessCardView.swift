//
//  WellnessCardView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 02/07/25.
//

import SwiftUI

struct WellnessCardView: View {
    let geometry: GeometryProxy
    let imageName: String
    let title: String
    let description: String
    let indicatorProgress: CGFloat

    var body: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 40)

            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 270, height: 210)
                .clipped()

            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.custom("TiemposHeadline-Regular", size: 24))
                    .fontWeight(.light)
                    .foregroundColor(.black)
                    .frame(alignment: .leading)
                    .padding(.top)
                    .padding(.leading, 6)

                Divider()
                    .foregroundColor(Color.black.opacity(0.8))
                    .padding([.leading, .trailing], 4)

                Text(description)
                    .font(.system(size: 16))
                    .fontWeight(.regular)
                    .foregroundColor(.black.opacity(0.4))
                    .frame(alignment: .leading)
                    .padding(.top, 6)
                    .padding(.leading, 6)
            }
        }
        .frame(width: 280)
        .padding(.leading,geometry.size.width * 0.06)
        .padding(.trailing, geometry.size.width * 0.04)
        .background(Color.white)
    }
}
