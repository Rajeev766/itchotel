//
//  BookBox.swift
//  itchotel
//
//  Created by Rajeev Choudhary on 08/07/25.
//

import SwiftUI

struct BookBox: View {
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height

            VStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: height * 0.01) {
                        Text("Where to ?")
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.035))
                            .foregroundColor(.white)
                        Text("Search Destination")
                            .fontWeight(.light)
                            .foregroundColor(.white.opacity(0.6))
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.045))
                    }
                    Spacer()
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: width * 0.05))
                        .foregroundColor(Color(hex: "#E5990B"))
                }
                .padding()
                .background(.ultraThinMaterial.opacity(1))
                .padding(.horizontal, width * 0.03)

                Divider()
                    .frame(height: 1)
                    .background(Color.white.opacity(0.2))
                    .padding(.horizontal, width * 0.05)
                
                HStack {
                    VStack(alignment: .leading, spacing: height * 0.01) {
                        Text("When?")
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.035))
                            .foregroundColor(.white)
                        Text("Select Dates")
                            .fontWeight(.light)
                            .foregroundColor(.white.opacity(0.6))
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.045))
                    }

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: width * 0.03))
                        .foregroundColor(Color(hex: "#E5990B"))

                    Divider()
                        .frame(width: 1, height: height * 0.16)
                        .background(Color.white.opacity(0.2))

                    VStack(alignment: .leading, spacing: height * 0.01) {
                        Text("Rooms & Guests")
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.035))
                            .foregroundColor(.white)
                        Text("1 Adult - 1 Room")
                            .font(.custom("TiemposHeadline-Regular", size: width * 0.045))
                            .foregroundColor(.white)
                    }

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: width * 0.03))
                        .foregroundColor(Color(hex: "#E5990B"))
                }
                .padding()
                .background(.ultraThinMaterial.opacity(1))
                .padding(.horizontal, width * 0.03)

                Button(action: {
                    print("Booking triggered")
                }) {
                    Text("Book a Stay")
                        .font(.custom("TiemposHeadline-Regular", size: width * 0.055))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, height * 0.08)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color(hex: "#FFB836"), Color(hex: "#DF9100")]),
                                startPoint: UnitPoint(x: 0.25, y: 0.0),
                                endPoint: UnitPoint(x: 1.0, y: 0.75)
                            )
                        )
                }
                .padding(.horizontal, width * 0.03)
            }
            .background(Color.clear)
        }
        .frame(height: 260)
    }
}

#Preview {
    BookBox()
}
