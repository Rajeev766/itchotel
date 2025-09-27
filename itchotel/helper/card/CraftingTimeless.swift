//
//  CraftingTimeless.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 03/07/25.
//

import SwiftUI

struct CraftingTimeless: View {
    var body: some View {
        VStack {
            Spacer(minLength: 60)
            
            Text("Crafting Timeless \nHospitality Experiences")
                .font(Font.custom("TiemposHeadline-Regular", size: 32))
                .fontWeight(.light)
                .foregroundColor(Color.black)
                .multilineTextAlignment(.leading)
                .padding(.trailing, 40)
            
            Spacer()
            
            Text("Crafted with timeless elegance and modern \nluxury, every stay, meal, and celebration is an \nunforgettable experience.")
                .font(.system(size: 18, weight: .light))
                .foregroundColor(Color.black.opacity(0.6))
                .multilineTextAlignment(.leading)
                .padding(.leading, 14)
            
            HStack(spacing: 4) {
                ScrollView(.horizontal, showsIndicators: true) {
                    HStack(spacing: 16) {
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Image("accom")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .foregroundColor(Color.black)
                                .frame(width: 300, height: 280)
                                .clipped()
                            
                            HStack {
                                Text("Accommodation")
                                    .font(Font.custom("TiemposHeadline-Regular", size: 22))
                                    .fontWeight(.light)
                                    .foregroundColor(Color.black)
                                Spacer()
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 18))
                                    .foregroundColor(Color.itcYellow)
                            }
                            .padding(.horizontal, 8)
                        }
                        .background(Color.white)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Image("restro")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 300, height: 280)
                                .clipped()
                            
                            HStack {
                                Text("Restaurant Reservation")
                                    .font(Font.custom("TiemposHeadline-Regular", size: 22))
                                    .fontWeight(.light)
                                    .foregroundColor(Color.black)
                                Spacer()
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 18))
                                    .foregroundColor(Color.itcYellow)
                            }
                            .padding(.horizontal, 8)
                        }
                        .background(Color.white)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Image("wed")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 300, height: 280)
                                .clipped()
                            
                            HStack {
                                Text("Meeting & Wedding")
                                    .font(Font.custom("TiemposHeadline-Regular", size: 22))
                                    .fontWeight(.light)
                                    .foregroundColor(Color.black)
                                Spacer()
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 18))
                                    .foregroundColor(Color.itcYellow)
                            }
                            .padding(.horizontal, 8)
                        }
                        .background(Color.white)
                    }
                    .padding(.horizontal)
                    Spacer(minLength: 60)
                }
            }
        }
    }
}
