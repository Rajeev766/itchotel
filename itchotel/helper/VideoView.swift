//
//  VideoView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 03/07/25.
//

import SwiftUI
import AVKit

struct VideoView: View {
    private let player = AVPlayer(url: Bundle.main.url(forResource: "yourVideo", withExtension: "mp4")!)

    var body: some View {
        ZStack(alignment: .bottom) {
            VideoPlayer(player: player)
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            
            LinearGradient(
                gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.5)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 200)
        }
        .onAppear {
            player.play()
        }
    }
}
