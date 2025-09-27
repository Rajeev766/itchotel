//
//  itchotelApp.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 30/06/25.
//

import SwiftUI

@main
struct itchotelApp: App {
    init() {
            UIPageControl.appearance().currentPageIndicatorTintColor = UIColor(Color.itcYellow)
            UIPageControl.appearance().pageIndicatorTintColor = UIColor(Color.itcYellow.opacity(0.3))
        }
    
    var body: some Scene {
        WindowGroup {
            LaunchAnimationView()
        }
    }
}
