//
//  Jenga: Party Edition
//  LobbyHostView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct LobbyHostView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager

    private var playerArray: [Player] {
        guard let players = manager.currentRoom?.players else { return [] }
        return Array(players.values)
    }
    
    private var playerCount: Int {
        playerArray.count
    }

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 9) {
                    Circle().fill(JColor.green).frame(width: 9, height: 9)
                    Text("ONLINE · share to invite")
                        .font(jFont(12))
                        .foregroundColor(JColor.green)
                    Spacer()
                    Text("Leave").font(jFont(12)).foregroundColor(JColor.pinkLight)
                        .onTapGesture {
                            manager.leaveRoom()
                            flow.goHome()
                        }
                }

                // Dynamic Room Code Box with Tap-to-Copy
                VStack(alignment: .leading, spacing: 0) {
                    Text("Party code")
                        .font(jFont(12, .medium))
                        .foregroundColor(Color(hex: "8a8a99"))
                    
                    Text(manager.currentRoomCode ?? "----")
                        .font(jFont(42, .bold))
                        .tracking(7)
                        .foregroundColor(.white)
                    
                    Text("tap to copy ⧉")
                        .font(jFont(13))
                        .foregroundColor(JColor.cyan)
                }
                .padding(.top, 8)
                .contentShape(Rectangle())
                .onTapGesture {
                    if let code = manager.currentRoomCode {
                        UIPasteboard.general.string = code
                    }
                }

                Text("\(playerCount) \(playerCount == 1 ? "player" : "players") in the room")
                    .font(jFont(13))
                    .foregroundColor(JColor.textSecondary)
                    .padding(.top, 18)
                    .padding(.bottom, 10)

                // Dynamic Player List
                VStack(spacing: 9) {
                    ForEach(playerArray) { player in
                        let isYou = player.id == manager.localPlayer?.id
                        
                        PlayerRow(
                            icon: player.isHost ? "⭐" : "🌮",
                            name: player.name,
                            isHost: player.isHost,
                            isYou: isYou
                        )
                    }
                }

                Spacer()

                VStack(spacing: 10) {
                    Text("Host picks rules & dares next")
                        .font(jFont(13))
                        .foregroundColor(JColor.textSecondary)
                        .frame(maxWidth: .infinity)
                        .padding(11)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(JColor.card)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color(hex: "2c2c3c"), lineWidth: 1)
                                )
                        )
                    
                    ChunkyButton(
                        title: "Set Up Game ›",
                        action: {
                            flow.show(.gameSetup)
                        }
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 20)
        }
    }
}

#Preview {
    LobbyHostView()
        .environmentObject(PartyFlow())
        .environmentObject(GameManager())
}
