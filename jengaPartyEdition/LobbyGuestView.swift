//
//  Jenga: Party Edition
//  LobbyGuestView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct LobbyGuestView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager

    // Move computations out of body into clean computed properties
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
                    Text("CONNECTED · party \(manager.currentRoomCode ?? "----")")
                        .font(jFont(12))
                        .foregroundColor(JColor.green)
                    Spacer()
                    Text("Leave").font(jFont(12)).foregroundColor(JColor.pinkLight)
                        .onTapGesture {
                            manager.leaveRoom()
                            flow.goHome()
                        }
                }

                Text("\(playerCount) \(playerCount == 1 ? "player" : "players") in the room")
                    .font(jFont(13))
                    .foregroundColor(JColor.textSecondary)
                    .padding(.top, 2)
                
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
                .padding(.top, 14)

                Spacer()

                VStack(spacing: 10) {
                    Text("Waiting for host to start…")
                        .font(jFont(15))
                        .foregroundColor(JColor.textSecondary)
                        .frame(maxWidth: .infinity)
                        
                    Text("You're Ready ✓")
                        .font(jFont(17, .bold))
                        .foregroundColor(Color(hex: "06301a"))
                        .frame(maxWidth: .infinity)
                        .padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(JColor.green))
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 20)
        }
        
        // Listen for host starting the game
        .onChange(of: manager.currentRoom?.gameState) { _, newState in
            if newState == "playing" {
                flow.show(.game)
            }
        }
    }
}

#Preview {
    LobbyGuestView()
        .environmentObject(PartyFlow())
        .environmentObject(GameManager())
}
