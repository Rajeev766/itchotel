//
//  HotelCardView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 03/07/25.
//

import SwiftUI

struct HotelCardView: View {
    let imageName: String
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 260, height: 174)
                .clipped()

            Text(title)
                .font(.custom("TiemposHeadline-Regular", size: 22))
                .fontWeight(.light)
                .foregroundColor(.black)
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(height: 55)

            Divider()
                .background(Color.gray.opacity(0.3))
                .frame(width: 260)

            Text(description)
                .padding(.top)
                .font(.system(size: 16))
                .foregroundColor(.black.opacity(0.6))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical)
        .frame(width: 320, alignment: .topLeading)
        .background(Color.white)
    }
}
