//
//  Jenga: Party Edition
//  WaitingView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct WaitingView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Text("Round \(gameState.round)").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    Spacer()
                    HStack(spacing: 7) {
                        Text(String(gameState.currentPlayer.prefix(1))).font(jFont(12, .bold)).foregroundColor(.white)
                            .frame(width: 24, height: 24).background(RoundedRectangle(cornerRadius: 7).fill(JColor.pink))
                        Text("\(gameState.currentPlayer)'s turn").font(jFont(12.5)).foregroundColor(JColor.pinkLight)
                        Circle().fill(JColor.green).frame(width: 7, height: 7)
                    }
                    .padding(.leading, 6).padding(.trailing, 11).padding(.vertical, 5)
                    .background(Capsule().fill(JColor.card))
                }

                Spacer()

                VStack(spacing: 2) {
                    Text("\(gameState.currentPlayer) is pulling…").font(jFont(20, .bold)).foregroundColor(.white)
                    Text("You're up next — get ready").font(jFont(13)).foregroundColor(JColor.textSecondary)
                }

                Spacer()

                HStack(spacing: 10) {
                    Text("Tower").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    SliderTrack(fraction: .constant(0.58), color: JColor.yellow)
                    Text("Wobbly").font(jFont(12, .bold)).foregroundColor(JColor.yellow)
                }
                .padding(.horizontal, 14).padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
            }
            .padding(.horizontal, 18).padding(.top, 12).padding(.bottom, 18)
        }
        .contentShape(Rectangle())
        .onTapGesture { flow.show(.game) }
    }
}

#Preview {
    WaitingView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
}
