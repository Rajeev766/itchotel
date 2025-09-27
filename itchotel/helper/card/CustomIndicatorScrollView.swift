//
//  CustomIndicatorScrollView.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 03/07/25.
//

import SwiftUI

struct CustomIndicatorScrollView<Content: View>: UIViewRepresentable {
    var showsHorizontalScrollIndicator: Bool = true
    var indicatorColor: UIColor
    let content: Content

    init(showsHorizontalScrollIndicator: Bool = true,
         indicatorColor: UIColor = .systemYellow, // change to your custom color
         @ViewBuilder content: () -> Content) {
        self.showsHorizontalScrollIndicator = showsHorizontalScrollIndicator
        self.indicatorColor = indicatorColor
        self.content = content()
    }

    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = showsHorizontalScrollIndicator
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor = .clear
        scrollView.indicatorStyle = .default
        scrollView.subviews.forEach { $0.removeFromSuperview() }
        scrollView.tintColor = indicatorColor

        let hosting = UIHostingController(rootView: content)
        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        hosting.view.backgroundColor = .clear

        scrollView.addSubview(hosting.view)

        NSLayoutConstraint.activate([
            hosting.view.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            hosting.view.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            hosting.view.heightAnchor.constraint(equalTo: scrollView.frameLayoutGuide.heightAnchor)
        ])

        return scrollView
    }

    func updateUIView(_ uiView: UIScrollView, context: Context) {}
}
