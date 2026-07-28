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

    private var myId: String { manager.localPlayer?.id ?? "" }
    private var activeIds: [String] { manager.activePlayerIds }
    private var iAmActive: Bool { activeIds.contains(myId) }
    private var iAmReady: Bool { manager.currentRoom?.readyPlayers.contains(myId) ?? false }
    private var readyCount: Int {
        activeIds.filter { manager.currentRoom?.readyPlayers.contains($0) ?? false }.count
    }

    // name and score for each player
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
    private var reason: String {
        manager.currentRoom?.lastEndReason ?? "knock"
    }
    private var knockedBy: String {
        manager.currentRoom?.lastKnockedBy ?? gameState.lastKnockedBy
    }
    private var roundWinner: String {
        manager.currentRoom?.lastRoundWinner ?? gameState.lastRoundWinner
    }
    private var topEmoji: String {
        reason == "attrition" ? "🏁" : "💥"
    }
    private var topLabel: String {
        reason == "attrition" ? "ROUND OVER" : "TOWER DOWN"
    }
    private var headline: String {
        reason == "attrition" ? "\(roundWinner) wins the round!" : "\(knockedBy) knocked it over!"
    }
    private var cardName: String {
        isElimination ? knockedBy : roundWinner
    }
    private var cardLine: String {
        isElimination ? "\(knockedBy) is out!" : "\(roundWinner) gets the point"
    }
    private var cardSub: String {
        if isElimination {
            return reason == "attrition" ? "last one standing" : "knocked the tower over"
        }
        return "Round winner · +1 point"
    }

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text(topEmoji).font(.system(size: 42))
                Text(topLabel).font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.pinkLight).padding(.top, 2)
                Text(headline).font(jFont(25, .bold)).foregroundColor(.white)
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
                            scoreBox("\(row.1)", row.0, row.0 == roundWinner ? JColor.yellow : JColor.textSecondary)
                        }
                    }
                    .padding(.top, 9)
                }

                Spacer()

                if iAmActive {
                    if iAmReady {
                        Text("Ready ✓ · waiting for others  (\(readyCount)/\(activeIds.count))")
                            .font(jFont(15, .bold)).foregroundColor(JColor.green)
                            .frame(maxWidth: .infinity).padding(16)
                            .background(RoundedRectangle(cornerRadius: 18).fill(JColor.card))
                    } else {
                        ChunkyButton(title: "I'm Ready", color: JColor.green, shadow: JColor.greenShadow, textColor: Color(hex: "06301a"), action: {
                            manager.markReady()
                        })
                    }
                } else {
                    Text("Waiting for players…  (\(readyCount)/\(activeIds.count))")
                        .font(jFont(15)).foregroundColor(JColor.textSecondary)
                        .frame(maxWidth: .infinity).padding(16)
                        .background(RoundedRectangle(cornerRadius: 18).fill(JColor.card))
                }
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
