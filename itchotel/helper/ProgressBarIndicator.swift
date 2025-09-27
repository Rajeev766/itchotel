//
//  AlwaysVisibleScrollView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 09/07/25.
//

import SwiftUI

struct ProgressBarIndicator: View {
    let progress: CGFloat
    let width: CGFloat
    let height: CGFloat
    let activeColor: Color
    let inactiveColor: Color

    var body: some View {
        ZStack(alignment: .leading) {
            Capsule()
                .fill(inactiveColor)
                .frame(width: width, height: height)

            Capsule()
                .fill(activeColor)
                .frame(width: width * progress, height: height)
                .animation(.easeOut(duration: 0.2), value: progress)
        }
    }
}
