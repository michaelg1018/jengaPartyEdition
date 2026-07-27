//
//  Jenga: Party Edition
//  SpectatorView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct SpectatorView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("— YOU'RE OUT —").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.pinkLight)
                Text("4th place").font(jFont(30, .bold)).foregroundColor(.white).padding(.top, 7)
                Text("You failed the dare 😬\nTopple the tower or fail a dare = out.")
                    .font(jFont(12.5)).foregroundColor(JColor.textSecondary)
                    .multilineTextAlignment(.center).padding(.top, 5)

                VStack(spacing: 0) {
                    Text("● SPECTATING").font(jFont(11.5)).foregroundColor(JColor.cyan)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text("\(gameState.currentPlayer)'s turn · \(gameState.players.count - gameState.outPlayers.count) players left").font(jFont(13.5)).foregroundColor(Color(hex: "eeeeee"))
                        .padding(.top, 40)
                }
                .padding(13)
                .frame(maxWidth: .infinity)
                .background(RoundedRectangle(cornerRadius: 18).fill(JColor.bg)
                    .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color(hex: "232333"), lineWidth: 1)))
                .padding(.top, 13)

                HStack(spacing: 9) {
                    reaction("👏"); reaction("😱"); reaction("🔥"); reaction("😂")
                }
                .padding(.top, 13)

                Spacer()

                Text("Keep watching").font(jFont(15)).foregroundColor(Color(hex: "cfd0e0"))
                    .frame(maxWidth: .infinity).padding(14)
                    .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))
                    .onTapGesture { flow.show(.results) }
            }
            .padding(.horizontal, 20).padding(.top, 58).padding(.bottom, 18)
        }
    }

    private func reaction(_ e: String) -> some View {
        Text(e).font(.system(size: 18))
            .padding(.horizontal, 15).padding(.vertical, 9)
            .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
    }
}

#Preview {
    SpectatorView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
}
