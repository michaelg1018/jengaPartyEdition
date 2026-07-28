//
//  Jenga: Party Edition
//  TitleView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct TitleView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 14) {
                    Text("JENGA")
                        .font(jFont(54, .bold))
                        .foregroundColor(.white)
                        .shadow(color: JColor.pink, radius: 0, x: 0, y: 4)

                    Text("PARTY EDITION")
                        .font(jFont(14, .bold))
                        .tracking(3)
                        .foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(JColor.cyan))
                }
                .padding(.top, 24)

                Spacer()

                Text("tap to start ▸")
                    .font(jFont(16))
                    .foregroundColor(Color(hex: "cfd0e0"))

                Spacer().frame(height: 24)
            }
            .padding(.horizontal, 24)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            // only start once, so tapping a few times doesnt stack screens
            if flow.path.isEmpty {
                flow.show(.login)
            }
        }
    }
}

#Preview {
    TitleView()
        .environmentObject(PartyFlow())
}
