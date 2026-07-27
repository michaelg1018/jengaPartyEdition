//
//  Jenga: Party Edition
//  RoundOverView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct RoundOverView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var profileService: ProfileService
    
    @EnvironmentObject var manager: GameManager

    // the name + score for each player, from the room if we have one
    private var scoreRows: [(String, Int)] {
        if let room = manager.currentRoom, !room.scores.isEmpty {
            return room.turnOrder.map { id in
                (room.players[id]?.name ?? "?", room.scores[id] ?? 0)
            }
        } else {
            return gameState.players.map { name in
                (name, gameState.scores[name] ?? 0)
            }
        }
    }

    private var isElimination: Bool {
        manager.currentRoom?.winCondition == "Elimination"
    }
    private var cardName: String {
        isElimination ? gameState.lastKnockedBy : gameState.lastRoundWinner
    }
    private var cardLine: String {
        isElimination ? "\(gameState.lastKnockedBy) is out!" : "\(gameState.lastRoundWinner) gets the point"
    }
    private var cardSub: String {
        isElimination ? "knocked the tower over" : "Round winner · +1 point"
    }

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("💥").font(.system(size: 42))
                Text("TOWER DOWN").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.pinkLight).padding(.top, 2)
                Text("\(gameState.lastKnockedBy) knocked it over!").font(jFont(25, .bold)).foregroundColor(.white)
                    .multilineTextAlignment(.center).padding(.top, 5)

                HStack(spacing: 11) {
                    Text(String(cardName.prefix(1))).font(jFont(16, .bold)).foregroundColor(.white)
                        .frame(width: 38, height: 38).background(RoundedRectangle(cornerRadius: 11).fill(JColor.pink))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(cardLine).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                        Text(cardSub).font(jFont(11.5, .medium)).foregroundColor(JColor.green)
                    }
                    Spacer()
                    if !isElimination {
                        Text("+1").font(jFont(20, .bold)).foregroundColor(JColor.green)
                    }
                }
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))
                .padding(.top, 20)

                if !isElimination {
                    HStack(spacing: 7) {
                        ForEach(scoreRows, id: \.0) { row in
                            scoreBox("\(row.1)", row.0, row.0 == gameState.lastRoundWinner ? JColor.yellow : JColor.textSecondary)
                        }
                    }
                    .padding(.top, 9)
                }

                Spacer()

                ChunkyButton(title: "Next Round ›", action: {
                    // if someone already won go to the results, otherwise keep playing
                    // use the room scores when we have a room, else the local ones
                    let over = manager.currentRoom != nil ? manager.gameOver : gameState.gameOver
                    if over {
                        flow.show(.results)
                    } else {
                        flow.show(.nextRound)
                    }
                })
            }
            .padding(.horizontal, 20).padding(.top, 40).padding(.bottom, 18)
        }
    }

    private func scoreBox(_ score: String, _ name: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(score).font(jFont(17, .bold)).foregroundColor(color)
            Text(name).font(jFont(10)).foregroundColor(JColor.textSecondary)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 11).fill(JColor.card))
    }
}

#Preview {
    RoundOverView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
        .environmentObject(ProfileService())
        .environmentObject(GameManager())
}
