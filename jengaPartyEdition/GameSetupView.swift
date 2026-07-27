//
//  Jenga: Party Edition
//  GameSetupView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct GameSetupView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager
    @EnvironmentObject var dareService: DareService
    @EnvironmentObject var gameState: GameState

    // variable for game settings
    @State private var winConditionIndex: Int = 0
    @State private var pointsIndex: Int = 1
    @State private var timerIndex: Int = 1
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Game Setup")

                setupBlock("Win condition",
                           SegBar(
                                options: ["Survivor · to 5", "Elimination"],
                                activeIndex: winConditionIndex,
                                onSelect: { winConditionIndex = $0})
                )
                setupBlock("Points to win",
                           SegBar(options: ["3", "5", "7"], activeIndex: pointsIndex, activeColor: JColor.cyan, activeText: JColor.cyanDark, onSelect: {pointsIndex = $0}))
                setupBlock("Turn timer",
                           SegBar(options: ["Off", "30s", "60s"], activeIndex:timerIndex, activeColor: JColor.cyan, activeText: JColor.cyanDark, onSelect: {timerIndex = $0 }))

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Customize Dares").font(jFont(14.5)).foregroundColor(JColor.yellow)
                        Text("\(dareService.libraryDares.count) dares active").font(jFont(11, .medium)).foregroundColor(Color(hex: "7a7a88"))
                    }
                    Spacer()
                    Text("›").font(jFont(18, .bold)).foregroundColor(JColor.yellow)
                }
                .padding(.horizontal, 15).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(JColor.yellow, lineWidth: 1.5)))
                .padding(.top, 16)
                .contentShape(Rectangle())
                .onTapGesture { flow.show(.dareCustom) }

                Spacer()

                ChunkyButton(
                    title: "Start Game ›",
                    action: {
                        // Map index choices to concrete setting values
                        let selectedWinCondition = winConditionIndex == 0 ? "Survivor" : "Elimination"
                        let selectedPoints = [3, 5, 7][pointsIndex]
                        let selectedTimer = [0, 30, 60][timerIndex]

                        let settings = GameSettings(
                            winCondition: selectedWinCondition,
                            pointsToWin: selectedPoints,
                            turnTimerSeconds: selectedTimer
                        )
                        
                        manager.startGame(settings:settings)

                        // grab the players from the lobby, or use some defaults if empty
                        var names = manager.currentRoom?.players.values.map { $0.name } ?? []
                        if names.isEmpty {
                            names = ["You", "Maya", "Leo", "Priya"]
                        }
                        gameState.startGame(players: names, pointsToWin: selectedPoints)

                        flow.show(.game)
                    }
                )
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 18)
        }
    }

    private func setupBlock<V: View>(_ title: String, _ control: V) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(jFont(13)).foregroundColor(JColor.textSecondary)
            control
        }
        .padding(.top, 14)
    }
}

#Preview {
    GameSetupView()
        .environmentObject(PartyFlow())
        .environmentObject(GameManager())
        .environmentObject(GameState())
}
