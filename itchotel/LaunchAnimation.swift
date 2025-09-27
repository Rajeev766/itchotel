//
//  LaunchAnimation.swift
//  ITC Hostels
//
//  Created by Rajeev Choudhary on 23/06/25.
//

import SwiftUI

struct LaunchAnimationView: View {
    @State private var isActive = false
    @State private var scaleEffect: CGFloat = 0.8
    @State private var opacity: Double = 0.5

    var body: some View {
        if isActive {
            ContentView()
        } else {
            VStack {
                Image("itc")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .scaleEffect(scaleEffect)
                    .opacity(opacity)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onAppear {
                withAnimation(.easeIn(duration: 3)) {
                    self.scaleEffect = 1.0
                    self.opacity = 1.0
                }
                

                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

struct LaunchAnimationView_Previews: PreviewProvider {
    static var previews: some View {
        LaunchAnimationView()
    }
}
