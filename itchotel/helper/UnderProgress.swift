//
//  UnderProgress.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 09/07/25.
//

import SwiftUI

struct UnderProgressView: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.black.opacity(0.8), Color.black.opacity(0.6)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: geometry.size.height * 0.04) {
                    Image(systemName: "hammer.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: geometry.size.width * 0.3)
                        .foregroundColor(.white.opacity(0.8))

                    Text("Under Progress")
                        .font(.custom("TiemposHeadline-Regular", size: min(geometry.size.width * 0.08, 34)))
                        .fontWeight(.light)
                        .foregroundColor(.white)

                    Text("We’re working on it.\nPlease check back soon.")
                        .font(.system(size: min(geometry.size.width * 0.045, 18)))
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                }
            }
        }
    }
}

#Preview {
    UnderProgressView()
}
