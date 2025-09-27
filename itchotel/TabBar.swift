//
//  TabBar.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 02/07/25.
//

import SwiftUI

struct CustomTabBarView: View {
    @State private var selectedTab = 0

    let tabItems: [(icon: String, title: String)] = [
        ("house.fill", "Home"),
        ("grp2", "Book"),
        ("grp", "Club ITC"),
        ("grp3", "Deals"),
        ("line.3.horizontal", "More")
    ]

    var body: some View {
        ZStack(alignment: .bottom) {
            HStack(spacing: 0) {
                ForEach(0..<tabItems.count, id: \.self) { index in
                    Button(action: {
                        selectedTab = index
                    }) {
                        VStack(spacing: 6) {
                            if UIImage(named: tabItems[index].icon) != nil {
                                Image(tabItems[index].icon)
                                    .resizable()
                                    .renderingMode(.template)
                                    .frame(width: 26, height: 26)
                            } else {
                                Image(systemName: tabItems[index].icon)
                                    .font(.system(size: 22))
                            }

                            Text(tabItems[index].title)
                                .font(.system(size: 12))
                                .frame(height: 16)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .foregroundColor(selectedTab == index ? Color.itcYellow : .white)
                    }
                }
            }
            .padding()
            .background(
                Color.black
                    .ignoresSafeArea(edges: .bottom)
                    .shadow(color: .black.opacity(0.3), radius: 10, y: -4)
            )
        }
    }
}

#Preview {
    CustomTabBarView()
}
