//
//  WellnessHighlightCardView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 03/07/25.
//

import SwiftUI

struct WellnessHighlightCardView: View {
    let imageName: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 300, height: 220)
                .clipped()

            Text(title)
                .font(.title3)
                .foregroundColor(.black)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            HStack(spacing: 6) {
                Text("Know More")
                    .font(.system(size: 16))
                    .fontWeight(.medium)
                    .foregroundColor(.itcYellow)
                    .underline(true)

                Image(systemName: "arrow.right")
                    .font(.system(size: 16))
                    .foregroundColor(.itcYellow)

                Spacer()
            }
        }
        .padding()
        .frame(width: 300)
        .background(Color.white)
    }
}
