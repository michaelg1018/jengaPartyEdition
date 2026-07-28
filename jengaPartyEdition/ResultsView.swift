//
//  Jenga: Party Edition
//  ResultsView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct ResultsView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var profileService: ProfileService // Profile sign-in information
    @EnvironmentObject var manager: GameManager // Player on THIS device
    
    @State private var hasRecordedResult = false // Guards for .onAppear potentially double counting result

    // the winner's name, from the room scores if we have them
    private var winnerName: String {
        if manager.currentRoom != nil {
            return manager.championName
        } else {
            return gameState.champion
        }
    }

    // everyone's name + score, best first
    private var standingRows: [(String, Int)] {
        if let room = manager.currentRoom, !room.scores.isEmpty {
            let pairs = room.turnOrder.map { id in
                (room.players[id]?.name ?? "?", room.scores[id] ?? 0)
            }
            return pairs.sorted { $0.1 > $1.1 }
        } else {
            return gameState.standings.map { name in
                (name, gameState.scores[name] ?? 0)
            }
        }
    }

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("🏆").font(.system(size: 50))
                Text("CHAMPION").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.yellow).padding(.top, 4)

                Text(String(winnerName.prefix(1))).font(jFont(32, .bold)).foregroundColor(.white)
                    .frame(width: 74, height: 74)
                    .background(RoundedRectangle(cornerRadius: 22).fill(JColor.pink))
                    .padding(.top, 12)

                Text("\(winnerName) — Champion!").font(jFont(30, .bold)).foregroundColor(.white).padding(.top, 10)
                Text("First to \(gameState.pointsToWin) points 🏆").font(jFont(13)).foregroundColor(JColor.textSecondary).padding(.top, 2)

                VStack(spacing: 8) {
                    ForEach(Array(standingRows.enumerated()), id: \.offset) { index, row in
                        HStack(spacing: 11) {
                            Text("\(index + 1)").font(jFont(14, .bold)).foregroundColor(Color(hex: "7a7a88")).frame(width: 24)
                            Text(String(row.0.prefix(1))).font(jFont(13, .bold)).foregroundColor(.white)
                                .frame(width: 30, height: 30).background(RoundedRectangle(cornerRadius: 9).fill(JColor.purple))
                            Text(row.0).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                            Spacer()
                            Text("\(row.1)").font(jFont(14, .bold)).foregroundColor(JColor.yellow)
                        }
                        .padding(.horizontal, 13).padding(.vertical, 10)
                        .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
                    }
                }
                .padding(.top, 18)

                Spacer()

                HStack(spacing: 10) {
                    Text("Home").font(jFont(15)).foregroundColor(Color(hex: "cfd0e0"))
                        .frame(maxWidth: .infinity).padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))
                        .onTapGesture {
                            manager.leaveRoom()
                            flow.goHome()
                        }
                    ChunkyButton(title: "Play Again ↺", action: {
                        // reset the room and take everyone back into a new game
                        manager.playAgain()
                    })
                }
            }
            .padding(.horizontal, 20).padding(.top, 50).padding(.bottom, 22)
        }
        .onAppear {
            guard !hasRecordedResult else { return }  // Record ONCE (in case of background refresh)
            hasRecordedResult = true
            
            // Ensure winner name matches profile name on this device
            let didWin = winnerName == (manager.localPlayer?.name ?? "")
            profileService.recordGameResults(won: didWin)
        }
    }
}

#Preview {
    ResultsView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
        .environmentObject(ProfileService())
        .environmentObject(GameManager())
}
